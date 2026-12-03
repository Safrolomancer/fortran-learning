#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source "$repo_dir/scripts/fortran.sh"
cd "$repo_dir"

select_fortran_mode "${1:-}"
source_dirs=(lessons exercises)
if [[ "$fortran_mode" != standard ]]; then
    source_dirs=("lessons/19-parallel-fundamentals/optional/$optional_kind"
                 "exercises/19-parallel-fundamentals/optional/$optional_kind")
    shift
    if (( $# != 0 )); then
        printf 'Optional builds take only the parallel mode.\n' >&2
        exit 2
    fi
fi
if (( $# > 0 )); then
    if (( $# != 1 )) || [[ -z "$1" || "$1" == */* || "$1" == . || "$1" == .. ]] ||
        [[ ! -d "lessons/$1" || ! -d "exercises/$1" ]]; then
        printf 'Usage: %s [topic-directory-name]\n' "${0##*/}" >&2
        exit 2
    fi
    source_dirs=("lessons/$1" "exercises/$1")
fi

find "${source_dirs[@]}" -type d \( -name support -o -name optional -o -name failures \) -prune -o \
    -type f -name '*.f90' ! -path 'lessons/09-modules/angle_math.f90' -print0 |
while IFS= read -r -d '' source_file; do
    sources=("$repo_dir/$source_file")
    case "$source_file" in
        lessons/09-modules/angle_report.f90)
            sources=("$repo_dir/lessons/09-modules/angle_math.f90" "${sources[@]}")
            ;;
        lessons/18-advanced-modern-fortran/submodule_report.f90)
            support="$repo_dir/lessons/18-advanced-modern-fortran/support"
            sources=("$support/doubling_api.f90" "$support/doubling_impl.f90" "${sources[@]}")
            ;;
        lessons/20-debugging-and-testing/*.f90)
            sources=("$repo_dir/lessons/20-debugging-and-testing/support/switch_api.f90" "${sources[@]}")
            ;;
    esac
    executable="$build_dir/${source_file%.f90}"
    mkdir -p "$(dirname "$executable")"
    printf 'Compiling %s\n' "${sources[@]#"$repo_dir/"}"
    compile_fortran "$build_dir/.modules/${source_file%.f90}" "$executable" "${sources[@]}"
done
