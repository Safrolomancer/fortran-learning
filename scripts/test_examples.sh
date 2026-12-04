#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
# Match program diagnostics independently of the GNU Fortran backtrace.
export GFORTRAN_ERROR_BACKTRACE=0

repo_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source "$repo_dir/scripts/fortran.sh"
if ! select_fortran_options "$@" || [[ -n "$topic" ]]; then
    printf 'Usage: %s [--debug|--release] [--openmp|--coarray=single|--coarray=lib]\n' "${0##*/}" >&2
    exit 2
fi
"$repo_dir/scripts/build_examples.sh" "$@"
bin_dir="$build_dir"
tests=0

run_example() {
    if [[ "$fortran_mode" == coarray-lib ]]; then
        "${CAFRUN:-cafrun}" -n 2 "$@"
    else
        "$@"
    fi
}

expect_output() {
    local program=$1 input=$2 pattern=$3
    shift 3
    expect_pattern "$program" "$input" 0 "$pattern" "$@"
}

expect_pattern() {
    local program=$1 input=$2 expected_status=$3 pattern=$4 output status=0
    shift 4

    output=$(printf '%s' "$input" | run_example "$bin_dir/$program" "$@" 2>&1) || status=$?
    if [[ "$status" != "$expected_status" ]] ||
        ! grep -Eq -- "$pattern" <<< "$output"; then
        printf 'FAIL %s (expected status %s and pattern %s, got status %s)\n%s\n' \
            "$program" "$expected_status" "$pattern" "$status" "$output" >&2
        exit 1
    fi
    ((tests += 1))
}

expect_failure() {
    local program=$1 input=$2 message=$3 output
    shift 3

    if output=$(printf '%s' "$input" | run_example "$bin_dir/$program" "$@" 2>&1) || [[ "$output" != *"$message"* ]]; then
        printf 'FAIL %s (expected failure with %s)\n%s\n' "$program" "$message" "$output" >&2
        exit 1
    fi
    ((tests += 1))
}

expect_block() {
    local program=$1 input=$2 block=$3 output

    if ! output=$(printf '%s' "$input" | run_example "$bin_dir/$program" 2>&1) ||
        [[ $'\n'$output$'\n' != *$'\n'"$block"$'\n'* ]]; then
        printf 'FAIL %s (expected output block)\n%s\nOutput:\n%s\n' "$program" "$block" "$output" >&2
        exit 1
    fi
    ((tests += 1))
}

expect_exact() {
    local program=$1 input=$2 expected=$3
    shift 3
    expect_status "$program" "$input" 0 "$expected" "$@"
}

expect_status() {
    local program=$1 input=$2 expected_status=$3 expected=$4 output status=0
    shift 4

    output=$(printf '%s' "$input" | run_example "$bin_dir/$program" "$@" 2>&1) || status=$?
    if [[ "$status" != "$expected_status" || "$output" != "$expected" ]]; then
        printf 'FAIL %s\nExpected (status %s):\n%s\nOutput (status %s):\n%s\n' \
            "$program" "$expected_status" "$expected" "$status" "$output" >&2
        exit 1
    fi
    ((tests += 1))
}

case "$fortran_mode" in
    openmp)
        export OMP_NUM_THREADS=2 OMP_DYNAMIC=FALSE OMP_THREAD_LIMIT=2
        openmp=lessons/19-parallel-fundamentals/optional/openmp
        expect_exact "$openmp/thread_team" '' 'Threads in team = 2'
        expect_exact "$openmp/parallel_loop" '' 'Squares = 1 4 9 16'
        expect_exact "$openmp/reduction_total" '' 'Total = 20'
        expect_exact "$openmp/synchronized_counter" '' 'Completed updates = 2'
        export OMP_NUM_THREADS=1
        expect_exact "$openmp/thread_team" '' 'Threads in team = 1'
        expect_exact "$openmp/synchronized_counter" '' 'Completed updates = 1'
        expect_exact exercises/19-parallel-fundamentals/optional/openmp/count_matches '' 'Matches = 2'
        export OMP_NUM_THREADS=2
        expect_exact exercises/19-parallel-fundamentals/optional/openmp/count_matches '' 'Matches = 2'
        ;;
    coarray-single|coarray-lib)
        if [[ "$fortran_mode" == coarray-single ]]; then
            expect_exact lessons/19-parallel-fundamentals/optional/coarray/image_values '' $'Images = 1\nTotal = 1'
            expect_exact exercises/19-parallel-fundamentals/optional/coarray/next_image '' 'Neighbor tag = 10'
        else
            expect_exact lessons/19-parallel-fundamentals/optional/coarray/image_values '' $'Images = 2\nTotal = 3'
            expect_exact exercises/19-parallel-fundamentals/optional/coarray/next_image '' 'Neighbor tag = 20'
        fi
        ;;
esac
if [[ "$fortran_mode" != standard ]]; then
    printf '%d %s checks passed.\n' "$tests" "$fortran_mode"
    exit 0
fi

fundamentals=lessons/01-fundamentals
expect_output "$fundamentals/hello_world" '' 'Hello, World!'
expect_output "$fundamentals/variables" '' 'Topic:[[:space:]]*Fortran fundamentals'
expect_output "$fundamentals/data_types" '' 'Logical:[[:space:]]*T'
expect_output "$fundamentals/data_types" '' 'Magnitude:[[:space:]]*5\.0'
expect_output "$fundamentals/input_output" $'Sample Student\n23.5\n' 'Temperature:[[:space:]]*23\.5'
expect_failure "$fundamentals/input_output" $'\n' 'Expected a name.'
expect_failure "$fundamentals/input_output" "$(printf '%51s' Ada)"$'\n23.5\n' 'Use at most 50 characters for the name.'
expect_failure "$fundamentals/input_output" $'Sample Student\n/\n' 'Expected a finite temperature.'
expect_output "$fundamentals/formatted_output" '' 'Temperature: +21\.38 deg C'
expect_output exercises/01-fundamentals/introduction '' 'Above us, only stars'
expect_exact exercises/01-fundamentals/format_sample '' $'Sample: 12\nTemperature: 21.38 deg C'

mathematics=lessons/02-mathematics
expect_output "$mathematics/arithmetic" '' 'Division:[[:space:]]*5\.0'
expect_output "$mathematics/math_functions" '' 'Base-10 logarithm:[[:space:]]*2\.0'
expect_output "$mathematics/precision" '' 'Double precision epsilon:[[:space:]]*2\.220446[0-9]+E-016'
expect_exact "$mathematics/kind_selection" '' \
    $'Count = 123456789012\nInteger range at least 12 = T\nReal precision at least 12 = T\nReal range at least 100 = T\nINT32 storage bits = 32\nINT64 storage bits = 64'
expect_output "$mathematics/unit_conversion" $'1000\n100\n' 'Kilometers:[[:space:]]*1\.0'
expect_output "$mathematics/unit_conversion" $'0.3048\n0\n' 'Feet:[[:space:]]*1\.0'
expect_output "$mathematics/unit_conversion" $'1000\n100\n' 'Kelvin:[[:space:]]*373\.(149999|150000)'
expect_output "$mathematics/unit_conversion" $'1000\n100\n' 'Fahrenheit:[[:space:]]*212\.0'
expect_failure "$mathematics/unit_conversion" $'/\n' 'Expected a finite distance.'
expect_failure "$mathematics/unit_conversion" $'1\nunknown\n' 'Expected a finite temperature.'
expect_failure "$mathematics/unit_conversion" $'1e308\n0\n' 'Distance conversion exceeds the finite range.'
expect_failure "$mathematics/unit_conversion" $'1\n1e308\n' 'Temperature conversion exceeds the finite range.'
expect_output "$mathematics/circle_area" $'2\n' 'Area: +1\.2566371E\+01 m\^2'
expect_failure "$mathematics/circle_area" $'-1\n' 'Radius is outside the supported range.'
expect_exact exercises/02-mathematics/math_checks '' $'Sine: 0.5000000\nCosine: 0.8660254\nSquare root: 9.0\nLogarithm: 2.0'

conditions=lessons/03-conditions
expect_output "$conditions/measurement_validation" $'80\n' '^Within the example range$'
expect_output "$conditions/measurement_validation" $'120.1\n' '^Outside the example range$'
expect_output "$conditions/measurement_validation" $'NaN\n' '^Invalid reading$'
expect_output "$conditions/measurement_validation" $'bad\n' '^Invalid reading$'
expect_output "$conditions/temperature_classification" $'-1\n' '^Below freezing$'
expect_output "$conditions/temperature_classification" $'0\n' '^Moderate$'
expect_output "$conditions/temperature_classification" $'30\n' '^Hot$'
expect_failure "$conditions/temperature_classification" $'-274\n' 'Temperature is below absolute zero.'
expect_output "$conditions/logical_expressions" '' '^Recording allowed: T$'
expect_output "$conditions/scientific_calculator" $'/\n9\n4\n' 'Result: +2\.25000000E\+00'
expect_output "$conditions/scientific_calculator" $'sqrt\n25\n' 'Result: +5\.00000000E\+00'
expect_failure "$conditions/scientific_calculator" $'/\n1\n0\n' 'Division by zero.'
expect_failure "$conditions/scientific_calculator" $'log\n0\n' 'Logarithm requires a positive operand.'
expect_failure "$conditions/scientific_calculator" $'sqrt\n-1\n' 'Square root requires a nonnegative operand.'
expect_failure "$conditions/scientific_calculator" $'^\n' 'Unknown operation.'
expect_failure "$conditions/scientific_calculator" "$(printf 'sqrt%13s' '!')"$'\n25\n' 'Use at most 16 characters for the operation.'
expect_exact exercises/03-conditions/recording_rule '' \
    $'Primary Backup Maintenance Allowed\nF F F F\nF T F T\nT F F T\nT T F T\nF F T F\nF T T F\nT F T F\nT T T F'

loops=lessons/04-loops
expect_output "$loops/arithmetic_mean" '' 'Mean: +7\.00 deg C'
expect_output "$loops/summation" '' '^Loop sum: 55$'
expect_output "$loops/summation" '' '^Formula sum: 55$'
expect_output "$loops/nested_loops" '' '^ +3 +6 +9 +12$'
expect_output "$loops/geometric_series" '' '^Partial sum: +1\.992187500$'
expect_output "$loops/iterative_square_root" '' '^Estimated square root: +1\.414213562373$'
expect_exact exercises/04-loops/sum_range '' $'Loop sum: 325\nFormula sum: 325\nOdd sum: 169'

arrays=lessons/05-arrays
expect_output "$arrays/array_sections" '' '^Count: 5$'
expect_output "$arrays/array_sections" '' '^First reading in deg C:[[:space:]]*18\.0$'
expect_output "$arrays/array_sections" '' '^Section \(1:5:2\) in deg C: 18\.0 22\.0 26\.0$'
expect_output "$arrays/array_sections" '' '^Sum in deg C:[[:space:]]*110\.0$'
expect_output "$arrays/array_sections" '' '^Last reading in K:[[:space:]]*299\.15$'
expect_output "$arrays/measurement_statistics" '' '^Minimum in mV:[[:space:]]*98\.00$'
expect_output "$arrays/measurement_statistics" '' '^Maximum in mV:[[:space:]]*102\.00$'
expect_output "$arrays/measurement_statistics" '' '^Mean in mV:[[:space:]]*100\.00$'
expect_output "$arrays/measurement_statistics" '' '^Sample standard deviation in mV:[[:space:]]*2\.00$'
expect_exact "$arrays/masked_arrays" '' $'Doubled positives = 8 0 14 0\nPacked positives = 4 7\nRestored positions = 4 0 7 0'
expect_exact exercises/05-arrays/temperature_records '' \
    $'First and last in deg C: 18 23\nSelected in deg C: 19 21 23\nSum in deg C: 63\nSelected in K: 292.15 294.15 296.15'

vectors=lessons/06-vectors
expect_output "$vectors/dot_products" '' '^Positive dot product \(intrinsic, loop\): +20\.00 +20\.00$'
expect_output "$vectors/dot_products" '' '^Orthogonal dot product \(intrinsic, loop\): +0\.00 +0\.00$'
expect_output "$vectors/dot_products" '' '^Mismatched vectors: vectors must have equal sizes\.$'
expect_output "$vectors/vector_geometry" '' '^Lever plus itself in m: +6\.00 +8\.00 +0\.00$'
expect_output "$vectors/vector_geometry" '' '^Lever minus \[1, 0, 0\] in m: +2\.00 +4\.00 +0\.00$'
expect_output "$vectors/vector_geometry" '' '^Half lever in m: +1\.50 +2\.00 +0\.00$'
expect_output "$vectors/vector_geometry" '' '^Lever length in m: +5\.00$'
expect_output "$vectors/vector_geometry" '' '^Lever direction: +0\.60 +0\.80 +0\.00$'
expect_output "$vectors/vector_geometry" '' '^Angle in deg: +36\.8699$'
expect_output "$vectors/vector_geometry" '' '^Torque in N m: +0\.00 +0\.00 +15\.00$'
expect_exact exercises/06-vectors/torque '' $'Torque in N m: 0 0 8\nSwapped in N m: 0 0 -8'

matrices=lessons/07-matrices
expect_block "$matrices/matrix_operations" '' $'A plus increments 2x3\n 2 3 4\n 5 6 7'
expect_block "$matrices/matrix_operations" '' $'Row increments 2x3\n 10 10 10\n 20 20 20'
expect_block "$matrices/matrix_operations" '' $'Transpose of A 3x2\n 1 4\n 2 5\n 3 6'
expect_block "$matrices/matrix_operations" '' $'A times identity 2x3\n 1 2 3\n 4 5 6'
expect_block "$matrices/matrix_operations" '' $'A times B (matmul) 2x2\n 58 64\n 139 154'
expect_block "$matrices/matrix_operations" '' $'A times B (manual) 2x2\n 58 64\n 139 154'
expect_output "$matrices/matrix_operations" '' '^Incompatible matrix shapes rejected\.$'
expect_exact exercises/07-matrices/identity_transpose '' \
    $'Left identity: T\nRight identity: T\nTranspose shape: 3 2\n1 4\n2 5\n3 6\nTranspose of product: T'

procedures=lessons/08-procedures
expect_output "$procedures/kinetic_energy" '' '^First trial in J:[[:space:]]*9\.00$'
expect_output "$procedures/kinetic_energy" '' '^Second trial in J:[[:space:]]*8\.00$'
expect_output "$procedures/kinetic_energy" '' '^Stationary trial in J:[[:space:]]*0\.00$'
expect_output "$procedures/kinetic_energy" '' '^Negative mass rejected\.$'
expect_output "$procedures/kinetic_energy" '' '^Missing speed rejected\.$'
expect_output "$procedures/kinetic_energy" '' '^Total in J:[[:space:]]*17\.00$'
expect_exact exercises/08-procedures/trial_momentum '' \
    $'Energy in J: 6.0, momentum in kg m/s: 6.0\nEnergy in J: 24.0, momentum in kg m/s: 12.0\nEnergy in J: .0, momentum in kg m/s: .0\nTrial rejected.\nTotal in J: 30.0\nTrial rejected.\nEnergy in J: 1500000.0, momentum in kg m/s: 3000.0\nTrial rejected.'

modules=lessons/09-modules
expect_output "$modules/angle_report" '' '^Reading 7:[[:space:]]*90\.000 deg$'
expect_output "$modules/angle_report" '' '^Reading in rad:[[:space:]]*1\.570796327$'
expect_output "$modules/angle_report" '' '^Half-turn in deg:[[:space:]]*180\.000$'
expect_output "$modules/angle_report" '' '^Negative quarter-turn in deg:[[:space:]]*-90\.000$'
expect_exact exercises/09-modules/angle_round_trip '' $'Radians: -0.7853981634\nDegrees:  -45.0'

files=lessons/10-file-io
test_dir=$(mktemp -d "$bin_dir/checks.XXXXXX")
trap 'rm -rf "$test_dir"' EXIT
csv_program="$bin_dir/$files/summarize_scores"
fixture="$test_dir/scores.csv"
csv="$test_dir/summary.csv"

printf 'id,score\n1,6\n2,7.5\n3,9\n4,7.5\n' > "$fixture"
"$csv_program" "$fixture" "$csv"
expected=$'metric,value\ncount,4\nminimum,6.000\nmaximum,9.000\nmean,7.500'
if [[ $(cat "$csv") != "$expected" ]]; then
    printf 'FAIL: unexpected score summary.\n' >&2
    exit 1
fi
((tests += 1))

expect_csv_failure() {
    local input=$1 output_path=$2 message=$3 output

    if output=$("$csv_program" "$input" "$output_path" 2>&1) || [[ "$output" != *"$message"* ]]; then
        printf 'FAIL %s (expected %s)\n%s\n' "$csv_program" "$message" "$output" >&2
        exit 1
    fi
    ((tests += 1))
}

printf 'id,score\n1,6\n2,7,5\n' > "$test_dir/malformed.csv"
expect_csv_failure "$test_dir/malformed.csv" "$test_dir/rejected.csv" 'Invalid CSV record at line 3.'
expect_csv_failure "$test_dir/missing.csv" "$test_dir/rejected.csv" 'Could not open input CSV'
printf 'id,value\n1,6\n' > "$test_dir/header.csv"
expect_csv_failure "$test_dir/header.csv" "$test_dir/rejected.csv" 'Expected header'
printf 'id,score\n1,\n' > "$test_dir/blank-score.csv"
expect_csv_failure "$test_dir/blank-score.csv" "$test_dir/rejected.csv" 'Invalid CSV record at line 2.'
printf 'id,score\n1,101\n' > "$test_dir/out-of-range.csv"
expect_csv_failure "$test_dir/out-of-range.csv" "$test_dir/rejected.csv" 'Invalid CSV record at line 2.'
test ! -e "$test_dir/rejected.csv"
expect_csv_failure "$fixture" "$csv" 'Could not create output CSV'
test "$(cat "$csv")" = "$expected"

printf '5,10\n' >> "$fixture"
expect_exact "$files/summarize_scores" '' 'Scores read: 5' "$fixture" "$test_dir/extended.csv"
printf 'metric,value\ncount,5\nminimum,6.000\nmaximum,10.000\nmean,8.000\n' | cmp - "$test_dir/extended.csv"
((tests += 1))

strings=lessons/11-strings
expect_exact "$strings/fixed_length" '' $'Initial = A\nPadded = [Ada   ]\nLEN = 6\nLEN_TRIM = 3\nPrefix = [Fortra]'
expect_exact "$strings/deferred_length" '' $'Draft length = 5\nFinal draft length = 11'
expect_exact "$strings/concatenation" '' $'Raw = [Ada   Byron ]\nJoined = [Ada Byron]'
expect_exact "$strings/substrings" '' $'First slash = 6\nFolder = notes/drafts\nName = intro\nMissing dot = 0'
expect_exact "$strings/comparison" '' \
    $'Left = [Ada   ]\nRight = [   Ada]\nEqual after shifting = T\nSame case = F\nAda precedes Bea in ASCII = T'

string_exercises=exercises/11-strings
expect_exact "$string_exercises/name_label" $'  Ada Byron   \n' 'Name: Ada Byron'
expect_exact "$string_exercises/name_label" $'\n' 'Name is required.'
expect_exact "$string_exercises/name_label" $'   \n' 'Name is required.'
expect_exact "$string_exercises/name_label" '' 'Name is required.'
expect_exact "$string_exercises/name_label" "$(printf '%40s' Ada)"$'\n' 'Name: Ada'
expect_failure "$string_exercises/name_label" "$(printf '%41s' Ada)"$'\n' 'Use at most 40 characters.'
expect_exact "$string_exercises/split_label" $'mode:edit\n' $'Key = mode\nValue = edit'
expect_exact "$string_exercises/split_label" $'mode:\n' 'Expected key:value.'
expect_exact "$string_exercises/split_label" $'mode\n' 'Expected key:value.'
expect_exact "$string_exercises/split_label" $' :edit\n' 'Expected key:value.'
expect_exact "$string_exercises/split_label" '' 'Expected key:value.'
expect_failure "$string_exercises/split_label" "$(printf 'mode:%36s' edit)"$'\n' 'Use at most 40 characters.'
expect_exact "$string_exercises/align_word" $'  draft\n' $'Left = [draft   ]\nRight = [   draft]\nWord length = 5'
expect_failure "$string_exercises/align_word" '' 'Expected a word line.'

types=lessons/12-derived-types
expect_exact "$types/components" '' $'Title = Read chapter\nPinned before update = F\nPinned after update = T'
expect_exact "$types/constructors" '' $'1 draft visible = F\n2 review visible = T'
expect_exact "$types/nested_types" '' $'Ada in Dublin\nPostcode = D02'
expect_exact "$types/type_arrays" '' $'Done before review = 1\nUpdated = Review\nDone after review = 2'
expect_exact "$types/type_bound" '' $'Finished with two sections = F\nFinished with three sections = T'

type_exercises=exercises/12-derived-types
expect_exact "$type_exercises/independent_copy" '' $'Chapter 1 original archived = F\nChapter 1 backup archived = T'
expect_exact "$type_exercises/first_unread" '' $'First unread = Types\nAll articles read.'
expect_exact "$type_exercises/counter_api" '' $'Initial = 0\nAfter two increments = 2'

memory=lessons/13-dynamic-memory
expect_exact "$memory/allocation_status" '' \
    $'Initially allocated = F\nAfter ALLOCATE = T\nTicket = 42\nAfter DEALLOCATE = F'
expect_exact "$memory/runtime_array" $'4\n' $'Size = 4\nSum = 10'
expect_exact "$memory/runtime_array" $'0\n' $'Size = 0\nSum = 0'
expect_failure "$memory/runtime_array" $'-1\n' 'Length must be from 0 to 10.'
expect_failure "$memory/runtime_array" $'11\n' 'Length must be from 0 to 10.'
expect_failure "$memory/runtime_array" $'bad\n' 'Expected an integer length.'
expect_exact "$memory/reallocation" '' $'Original size = 2\nNew size = 3\nValues = 2 4 6'
expect_exact "$memory/local_lifetime" '' $'Allocated on entry = F\nBuffer size = 2\nAllocated on entry = F\nBuffer size = 3'
expect_exact "$memory/transfer_allocation" '' $'Pending allocated = F\nCurrent allocated = T\nCurrent values = 10 20 30'

memory_exercises=exercises/13-dynamic-memory
expect_exact "$memory_exercises/runtime_table" $'2 3\n' $'Shape = 2 x 3\nElement count = 6\nSum = 6'
expect_exact "$memory_exercises/runtime_table" $'0 3\n' $'Shape = 0 x 3\nElement count = 0\nSum = 0'
expect_exact "$memory_exercises/resize_list" '' $'Values = 4 7 9\nExpanded allocated = F'
expect_exact "$memory_exercises/replace_values" '' $'Allocated before call = T\nAllocated on entry = F\nNew values = 0 0 0'

pointers=lessons/14-pointers
expect_exact "$pointers/association" '' \
    $'Initially associated = F\nAssociated with value = T\nValue through pointer = 12\nAfter NULLIFY = F\nTarget still holds = 12'
expect_exact "$pointers/reassignment" '' \
    $'First after assignment = 6\nFirst after reassociation = 6\nSecond after assignment = 9'
expect_exact "$pointers/array_view" '' $'View = 20 40\nTarget = 10 21 30 41 50'
expect_exact "$pointers/shared_target" '' $'Same target = T\nFirst associated = F\nTarget after second writes = 4'
expect_exact "$pointers/target_lifetime" '' $'Sum through view = 10\nView associated = F\nTarget allocated = F'

pointer_exercises=exercises/14-pointers
expect_exact "$pointer_exercises/select_target" $'1\n' 'Selected = 11'
expect_exact "$pointer_exercises/select_target" $'2\n' 'Selected = 22'
expect_exact "$pointer_exercises/select_target" $'3\n' 'No target selected.'
expect_exact "$pointer_exercises/edit_slice" '' $'Tail = 30 40\nValues = 1 2 30 40'
expect_exact "$pointer_exercises/block_target" '' \
    $'Associated on entry = F\nValue in block = 30\nAssociated before exit = F'

errors=lessons/15-error-handling
expect_exact "$errors/read_status" $'12\n' 'Integer = 12'
expect_exact "$errors/read_status" '' 'Reached end of input.'
expect_pattern "$errors/read_status" $'oops\n' 1 '^Could not read integer\. .+$'
expect_exact "$errors/validate_count" $' 12 \n' 'Accepted count = 12'
expect_exact "$errors/validate_count" "$(printf '%64d' 1)"$'\n' 'Accepted count = 1'
expect_status "$errors/validate_count" $'\n' 1 'Use decimal digits only.'
expect_status "$errors/validate_count" $'2 3\n' 1 'Use decimal digits only.'
expect_status "$errors/validate_count" $'21\n' 1 'Count must be from 1 to 20.'
expect_status "$errors/validate_count" $'999999999999999999999999999\n' 1 'Count is too large for an integer.'
expect_status "$errors/validate_count" "$(printf '%65d' 1)"$'\n' 1 'Use at most 64 characters.'
expect_status "$errors/validate_count" '' 1 'Expected a line of input.'
expect_output "$errors/allocation_errors" '' '^Allocated size = 2$'
expect_output "$errors/allocation_errors" '' '^Repeated allocation failed\. .+$'
expect_output "$errors/allocation_errors" '' '^Allocated after cleanup = F$'

printf 'Study Fortran\n' > "$test_dir/file.txt"
touch "$test_dir/empty.txt"
expect_exact "$errors/file_errors" '' 'First line = Study Fortran' "$test_dir/file.txt"
expect_exact "$errors/file_errors" '' 'Input file is empty.' "$test_dir/empty.txt"
expect_failure "$errors/file_errors" '' 'Could not open input file.' "$test_dir/missing.txt"
expect_exact "$errors/termination_status" '' 'Finished normally.' success
expect_status "$errors/termination_status" '' 2 'Stopped with an error.' failure

error_exercises=exercises/15-error-handling
expect_exact "$error_exercises/read_level" $'3\n' 'Level = 3'
expect_status "$error_exercises/read_level" '' 1 'No level was supplied.'
expect_pattern "$error_exercises/read_level" $'bad\n' 2 '^Invalid integer\. .+$'
expect_status "$error_exercises/read_level" $'6\n' 3 'Level must be from 1 to 5.'
expect_status "$error_exercises/read_level" $'/\n' 3 'Level must be from 1 to 5.'
expect_exact "$error_exercises/create_note" '' 'Note created.' "$test_dir/new note.txt"
expect_failure "$error_exercises/create_note" '' 'Could not create note.' "$test_dir/new note.txt"
printf 'Fortran practice\n' | cmp - "$test_dir/new note.txt"
((tests += 1))
expect_output "$error_exercises/release_buffer" '' '^Deallocation failed\. .+$'
expect_output "$error_exercises/release_buffer" '' '^Buffer allocated = F$'

oop=lessons/16-object-oriented-programming
expect_exact "$oop/encapsulation" '' $'Title = Fortran\nPages = 1'
expect_exact "$oop/extension" '' $'Inherited number = 7\nOwner = Ada'
expect_exact "$oop/overriding" '' $'Message\nReminder'
expect_exact "$oop/deferred_binding" '' 'Result = 13'
expect_exact "$oop/select_message" '' $'Tag = draft\nRecord = 2'
expect_exact "$oop/finalization" '' $'Session in use\nFinalizing session 7\nAfter block'
expect_exact "$oop/composition" '' $'Folder label = Notes\nItems = 2'
oop_exercises=exercises/16-object-oriented-programming
expect_exact "$oop_exercises/bounded_counter" '' 'Count = 2'
expect_exact "$oop_exercises/scoring_rules" '' $'Score = 3\nScore = 6'
expect_exact "$oop_exercises/buffer_lifetime" '' $'Releasing elements = 3\nAllocated = F'

generics=lessons/17-generic-interfaces
expect_exact "$generics/overloaded_name" '' $'Integer = 5\nReal = 4.5'
expect_exact "$generics/defined_operator" '' 'Pair = 4 7'
expect_exact "$generics/defined_assignment" '' $'One = T\nZero = F'
expect_exact "$generics/callback" '' 'Transformed twice = 5'
expect_exact "$generics/procedure_selection" '' $'Initially associated = F\nIncrement = 5\nDouble = 8'
expect_exact "$generics/external_interfaces" '' $'Explicit = 10\nImplicit = 10'
generic_exercises=exercises/17-generic-interfaces
expect_exact "$generic_exercises/first_value" '' $'First integer = 4\nFirst character = F'
expect_exact "$generic_exercises/elemental_offset" '' $'Integers = 3 4 5\nReals = 1.5 2.5'
expect_exact "$generic_exercises/combine_tags" '' 'Tag = unit-1'

modern=lessons/18-advanced-modern-fortran
expect_exact "$modern/elemental_transform" '' $'Scalar = 9\nArray = 1 4 9\nRecursive sum = 15'
expect_exact "$modern/local_names" '' 'Values = 2 7 9'
expect_exact "$modern/optional_offset" '' $'Default total = 4\nAdjusted total = 9'
expect_exact "$modern/rank_selection" '' $'Scalar = 4\nVector total = 15\nOther rank = 2'
expect_exact "$modern/c_interop" '' 'C abs = 7'
expect_exact "$modern/ieee_values" '' $'Ordinary value finite = T\nMissing value is NaN = T'
expect_exact "$modern/parameterized_type" '' 'Higher decimal precision = T'
expect_exact "$modern/submodule_report" '' 'Doubled = 12'
modern_exercises=exercises/18-advanced-modern-fortran
expect_exact "$modern_exercises/report_value" '' $'Integer = 5\nText = draft\nUnsupported type'
expect_exact "$modern_exercises/transfer_buffer" '' $'Pending allocated = F\nCurrent sum = 300'
expect_exact "$modern_exercises/offset_section" '' 'Updated = 4 3 3 5 5'

expect_exact lessons/19-parallel-fundamentals/independent_loops '' $'Values = 3 5 7 9\nResults agree = T'
expect_exact exercises/19-parallel-fundamentals/concurrent_mask '' 'Values = 0 8 0 6'

debugging=lessons/20-debugging-and-testing
expect_exact "$debugging/validated_switch" '' 'Active = T' on
expect_exact "$debugging/validated_switch" '' 'Active = F' off
expect_status "$debugging/validated_switch" '' 2 'Expected on or off.' maybe
expect_status "$debugging/validated_switch" '' 1 'Supply one switch token of at most 16 characters.'
expect_status "$debugging/validated_switch" '' 1 'Supply one switch token of at most 16 characters.' on off
expect_exact "$debugging/unit_checks" '' 'Switch unit checks passed.'
expect_exact "$debugging/integration_checks" '' 'File and parser work together.'
expect_exact "$debugging/regression_checks" '' 'Empty and partial tokens rejected.'
debugging_exercises=exercises/20-debugging-and-testing
expect_exact "$debugging_exercises/safe_index" $'2\n' 'Value = 20'
expect_status "$debugging_exercises/safe_index" $'4\n' 1 'Expected an index from 1 to 3.'
expect_status "$debugging_exercises/safe_index" $'bad\n' 1 'Expected an index from 1 to 3.'
expect_status "$debugging_exercises/safe_index" '' 1 'Expected an index from 1 to 3.'
expect_exact "$debugging_exercises/check_clip" '' 'Clip checks passed.'
expect_exact "$debugging_exercises/regression_mean" '' 'Mean = 1.5'

optimisation=lessons/21-compiler-optimisation
expect_exact "$optimisation/column_order" '' $'First column = 1 2\nFirst row = 1 3 5\nElement order = 1 2 3 4 5 6'
expect_exact "$optimisation/clock_resolution" '' $'Wall clock available = T\nCPU timer available = T'
expect_output "$optimisation/loop_benchmark" '' '^Column order checksum = 314572800$'
expect_output "$optimisation/loop_benchmark" '' '^Row order checksum = 314572800$'
expect_exact "$optimisation/vector_demo" '' 'Values = 2.0 3.0 4.0'
expect_output "$optimisation/array_temporary" '' '^Section contiguous = F$'
expect_output "$optimisation/array_temporary" '' '^Updated = 11 2 13 4 15 6$'
optimisation_exercises=exercises/21-compiler-optimisation
expect_exact "$optimisation_exercises/column_walk" '' 'In memory order = 11 12 21 22 31 32'
expect_exact "$optimisation_exercises/strided_update" '' $'Dummy contiguous = F\nValues = 1 4 3 8 5 12'
expect_exact "$optimisation_exercises/check_profiles" '' 'Checksum = 30'

practices=lessons/22-best-practices
expect_exact "$practices/module_api" '' 'Item 12'
expect_exact "$practices/procedure_contract" '' 'Positive count = 2'
expect_exact "$practices/owned_buffer" '' $'Selected = 2 4\nEmpty result size = 0'
expect_exact "$practices/precision_contract" '' 'Within tolerance = T'
expect_exact "$practices/checked_lookup" '' $'Last value = 7\nNo value available.'
expect_exact "$practices/portable_output" '' 'Message written to standard output.'
practices_exercises=exercises/22-best-practices
expect_exact "$practices_exercises/normalize_name" '' 'Name checks passed.'
expect_exact "$practices_exercises/validate_tag" '' 'Tag checks passed.'
expect_exact "$practices_exercises/mean_as_real" '' 'Mean checks passed.'

printf '%d lesson and exercise checks passed.\n' "$tests"
