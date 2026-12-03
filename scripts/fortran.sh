#!/usr/bin/env bash
# Shared compiler settings. Source this file from a build or test script.

select_fortran_mode() {
    fortran_mode=standard
    compiler=${FC:-gfortran}
    fortran_flags=(-std=f2018 -Wall -Wextra -fcheck=all)
    build_dir="$repo_dir/build/examples"

    case "${1:-}" in
        --openmp)
            fortran_mode=openmp
            optional_kind=openmp
            fortran_flags+=(-fopenmp)
            ;;
        --coarray=single|--coarray=lib)
            fortran_mode="coarray-${1#*=}"
            optional_kind=coarray
            fortran_flags+=("-fcoarray=${1#*=}")
            if [[ "$fortran_mode" == coarray-lib ]]; then
                compiler=${FC:-caf}
            fi
            ;;
    esac

    if [[ "$fortran_mode" != standard ]]; then
        build_dir="$repo_dir/build/$fortran_mode"
    fi
}

run_fortran() {
    local build_dir=$1
    shift

    mkdir -p "$build_dir"
    (
        cd "$build_dir"
        "$compiler" "${fortran_flags[@]}" -J "$build_dir" "$@"
    )
}

compile_fortran() {
    local build_dir=$1
    local executable=$2
    shift 2

    run_fortran "$build_dir" "$@" -o "$executable"
}
