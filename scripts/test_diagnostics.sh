#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
export GFORTRAN_ERROR_BACKTRACE=1
ulimit -c 0

repo_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source "$repo_dir/scripts/fortran.sh"
select_fortran_mode
fortran_flags+=(-g -O0 -Wconversion -fbacktrace -ffpe-trap=invalid,zero,overflow)
failures="$repo_dir/lessons/20-debugging-and-testing/failures"
mkdir -p "$repo_dir/build"
diagnostic_dir=$(mktemp -d "$repo_dir/build/diagnostics.XXXXXX")
trap 'rm -rf "$diagnostic_dir"' EXIT

if run_fortran "$diagnostic_dir" -fsyntax-only "$failures/syntax_error.f90" >"$diagnostic_dir/syntax" 2>&1 ||
    ! grep -q 'Error:' "$diagnostic_dir/syntax"; then
    cat "$diagnostic_dir/syntax" >&2
    printf 'FAIL: expected a compiler syntax error.\n' >&2
    exit 1
fi

run_fortran "$diagnostic_dir" -c "$failures/uninitialized_value.f90" >"$diagnostic_dir/warnings" 2>&1
if ! grep -Eiq 'warning:.*uninitialized' "$diagnostic_dir/warnings"; then
    cat "$diagnostic_dir/warnings" >&2
    printf 'FAIL: expected an uninitialized-value warning.\n' >&2
    exit 1
fi

expect_runtime_error() {
    local program=$1 input=$2 pattern=$3 status=0
    local output="$diagnostic_dir/$program.log"

    compile_fortran "$diagnostic_dir" "$diagnostic_dir/$program" "$failures/$program.f90"
    (printf '%s\n' "$input" | "$diagnostic_dir/$program") >"$output" 2>&1 || status=$?
    if (( status == 0 )) || ! grep -Eiq "$pattern" "$output"; then
        cat "$output" >&2
        printf 'FAIL: expected a runtime diagnostic from %s.\n' "$program" >&2
        exit 1
    fi
}

expect_runtime_error bounds_error 4 'above upper bound'
floating_signal='SIGFPE|Floating point exception'
if [[ $(uname -s):$(uname -m) == Darwin:arm64 ]]; then
    floating_signal+='|SIGILL'
fi
expect_runtime_error floating_exception 0 "$floating_signal"
printf '4 intentional diagnostics checks passed.\n'
