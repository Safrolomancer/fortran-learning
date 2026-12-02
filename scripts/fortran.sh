#!/usr/bin/env bash
# Shared compiler settings. Source this file from a build or test script.

run_fortran() {
    local build_dir=$1
    shift

    mkdir -p "$build_dir"
    (
        cd "$build_dir"
        "${FC:-gfortran}" -std=f2018 -Wall -Wextra -fcheck=all -J "$build_dir" "$@"
    )
}

compile_fortran() {
    local build_dir=$1
    local executable=$2
    shift 2

    run_fortran "$build_dir" "$@" -o "$executable"
}
