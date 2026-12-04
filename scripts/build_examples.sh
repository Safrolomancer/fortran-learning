#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source "$repo_dir/scripts/fortran.sh"
cd "$repo_dir"

if ! select_fortran_options "$@"; then
    printf 'Usage: %s [--debug|--release] [topic-directory-name|--openmp|--coarray=single|--coarray=lib]\n' \
        "${0##*/}" >&2
    exit 2
fi
source_dirs=(lessons exercises)
if [[ "$fortran_mode" != standard ]]; then
    source_dirs=("lessons/19-parallel-fundamentals/optional/$optional_kind"
                 "exercises/19-parallel-fundamentals/optional/$optional_kind")
elif [[ -n "$topic" ]]; then
    if [[ "$topic" == */* || "$topic" == . || "$topic" == .. || ! -d "lessons/$topic" || ! -d "exercises/$topic" ]]; then
        printf 'Unknown topic directory: %s\n' "$topic" >&2
        exit 2
    fi
    source_dirs=("lessons/$topic" "exercises/$topic")
fi

find "${source_dirs[@]}" -type d \( -name support -o -name optional -o -name failures \) -prune -o \
    -type f -name '*.f90' ! -path 'lessons/09-modules/angle_math.f90' -print0 |
while IFS= read -r -d '' source_file; do
    sources=("$repo_dir/$source_file")
    case "$source_file" in
        lessons/09-modules/angle_report.f90|exercises/09-modules/angle_round_trip.f90)
            sources=("$repo_dir/lessons/09-modules/angle_math.f90" "${sources[@]}")
            ;;
        lessons/18-advanced-modern-fortran/submodule_report.f90)
            support="$repo_dir/lessons/18-advanced-modern-fortran/support"
            sources=("$support/doubling_api.f90" "$support/doubling_impl.f90" "${sources[@]}")
            ;;
        lessons/20-debugging-and-testing/*.f90)
            sources=("$repo_dir/lessons/20-debugging-and-testing/support/switch_api.f90" "${sources[@]}")
            ;;
        lessons/21-compiler-optimisation/loop_benchmark.f90)
            sources=("$repo_dir/lessons/21-compiler-optimisation/support/loop_kernels.f90" "${sources[@]}")
            ;;
        lessons/21-compiler-optimisation/vector_demo.f90)
            sources=("$repo_dir/lessons/21-compiler-optimisation/support/vector_kernel.f90" "${sources[@]}")
            ;;
        lessons/22-best-practices/module_api.f90)
            sources=("$repo_dir/lessons/22-best-practices/support/label_api.f90" "${sources[@]}")
            ;;
    esac
    executable="$build_dir/${source_file%.f90}"
    mkdir -p "$(dirname "$executable")"
    printf 'Compiling %s\n' "${sources[@]#"$repo_dir/"}"
    compile_fortran "$build_dir/.modules/${source_file%.f90}" "$executable" "${sources[@]}"
done
