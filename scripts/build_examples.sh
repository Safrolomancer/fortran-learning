#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source "$repo_dir/scripts/fortran.sh"
cd "$repo_dir"

module_dir=lessons/09-modules
module_build="$repo_dir/build/examples/$module_dir"
printf 'Compiling %s\n' "$module_dir/angle_math.f90" "$module_dir/angle_report.f90"
run_fortran "$module_build" -c "$repo_dir/$module_dir/angle_math.f90" -o angle_math.o
compile_fortran "$module_build" "$module_build/angle_report" \
    "$repo_dir/$module_dir/angle_report.f90" "$module_build/angle_math.o"

find lessons exercises -type f -name '*.f90' \
    ! -path "$module_dir/angle_math.f90" ! -path "$module_dir/angle_report.f90" -print0 | while IFS= read -r -d '' source_file; do
    executable="$repo_dir/build/examples/${source_file%.f90}"
    printf 'Compiling %s\n' "$source_file"
    compile_fortran "$(dirname "$executable")" "$executable" "$repo_dir/$source_file"
done
