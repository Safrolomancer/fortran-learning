# Compiler optimisation exercises

## Visit contiguous elements

Fill a 2-by-3 array with `row + 10 * column`, keeping the leftmost index in the inner loop. Flatten the result and expect `In memory order = 11 12 21 22 31 32`. [Worked solution](column_walk.f90)

## Update a strided section directly

Pass the even positions of `[1, 2, 3, 4, 5, 6]` to an assumed-shape dummy without `contiguous`. Double the section. Expect `Dummy contiguous = F` and `Values = 1 4 3 8 5 12`. Compare the array temporary warning with the lesson's contiguous dummy. [Worked solution](strided_update.f90)

## Compare debug and release output

Multiply each element of `[1, 2, 3, 4]` by its position, then verify the sum. Build with `--debug 21-compiler-optimisation` and `--release 21-compiler-optimisation`. Run the resulting `check_profiles` under `build/examples/exercises/21-compiler-optimisation/` and `build/release/exercises/21-compiler-optimisation/`. Both print `Checksum = 30`. [Worked solution](check_profiles.f90)
