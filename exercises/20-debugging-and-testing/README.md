# Debugging and testing exercises

Build the solutions with `./scripts/build_examples.sh 20-debugging-and-testing`.

## Reject a bad index

Validate the integer index before looking up an element in `[10, 20, 30]`. Input `2` prints `Value = 20`. Input `4`, `bad`, or end of input prints `Expected an index from 1 to 3.` and exits with status 1. [Worked solution](safe_index.f90)

## Test a clip function

Write a pure function that clamps integers to 0 through 10. Assert that inputs `-1`, `4`, and `11` yield `0`, `4`, and `10`. Expect `Clip checks passed.`. [Worked solution](check_clip.f90)

## Protect a mean from integer truncation

For a nonempty integer array, compute the mean after conversion to `real64`. Assert that the result for `[1, 2]` is 1.5 within a floating-point tolerance. Expect `Mean = 1.5`. Change the implementation to integer division and check that the assertion fails. [Worked solution](regression_mean.f90)
