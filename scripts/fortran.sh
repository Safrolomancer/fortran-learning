#!/usr/bin/env bash
# Shared compiler settings. Source this file from a build or test script.

select_fortran_options() {
    build_profile=debug
    case "${1:-}" in
        --debug|--release)
            build_profile=${1#--}
            shift
            ;;
    esac

    fortran_mode=standard
    compiler=${FC:-gfortran}
    fortran_flags=(-std=f2018 -Wall -Wextra)
    build_dir="$repo_dir/build/examples"
    if [[ "$build_profile" == debug ]]; then
        fortran_flags+=(-g -O0 -fcheck=all -fbacktrace)
    else
        fortran_flags+=(-O2)
        build_dir="$repo_dir/build/release"
    fi

    case "${1:-}" in
        --openmp)
            fortran_mode=openmp
            optional_kind=openmp
            fortran_flags+=(-fopenmp)
            shift
            ;;
        --coarray=single|--coarray=lib)
            fortran_mode="coarray-${1#*=}"
            optional_kind=coarray
            fortran_flags+=("-fcoarray=${1#*=}")
            if [[ "$fortran_mode" == coarray-lib ]]; then
                compiler=${FC:-caf}
            fi
            shift
            ;;
    esac

    if [[ "$fortran_mode" != standard ]]; then
        build_dir="$repo_dir/build/$fortran_mode"
        if [[ "$build_profile" == release ]]; then
            build_dir+=-release
        fi
    fi

    topic=${1:-}
    if (( $# > 1 )) || { (( $# == 1 )) && [[ -z "$topic" || "$topic" == -* || "$fortran_mode" != standard ]]; }; then
        return 2
    fi
}

run_fortran() {
    local module_dir=$1
    shift

    mkdir -p "$module_dir"
    (
        cd "$module_dir"
        "$compiler" "${fortran_flags[@]}" -J "$module_dir" "$@"
    )
}

compile_fortran() {
    local module_dir=$1
    local executable=$2
    shift 2

    run_fortran "$module_dir" "$@" -o "$executable"
}
