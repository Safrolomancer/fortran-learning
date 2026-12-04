# Loops exercises

**Objectives** Practise initialization, counted loops with a step, nested loops, and convergence with an iteration limit.

## Arithmetic mean

Accumulate five temperature readings `[3, 5, 6, 8, 13]` °C and divide by the number of readings using real arithmetic. Expect `7` °C. As an extension, read the sample count and reject zero or negative counts before the loop. [Mean example](../../lessons/04-loops/arithmetic_mean.f90)

## Summation

Sum the integers from 1 to 25 and compare the result with `n*(n+1)/2`. Both values should be `325`. Use a step of 2 to sum only the odd integers and compare with `169`. [Summation example](../../lessons/04-loops/summation.f90)

## Nested loops

Print a multiplication table with four rows and three columns. Start a new output line after the inner loop. Check the first row `1 2 3` and the last row `4 8 12`. [Nested loops example](../../lessons/04-loops/nested_loops.f90)

## Mathematical series

Sum the first ten terms of `1 + r + r**2 + ...` with `r = 0.5`, updating each term by multiplication. Expect `1.998046875`. Record the difference from the infinite sum at five and ten terms. [Series example](../../lessons/04-loops/geometric_series.f90)

## Iterative calculations

Apply Newton's update `x_next = (x + a/x)/2` to `a = 10`, starting from `x = 1`. Stop when successive estimates differ by at most `1e-12` or after 30 iterations. Compare with `sqrt(10.0_real64)` and check that `abs(x_next**2 - a)` is below `1e-11`. [Iteration example](../../lessons/04-loops/iterative_square_root.f90)

## Reference solution

Build from the repository root with `./scripts/build_examples.sh 04-loops`. Run `./build/examples/exercises/04-loops/sum_range` to check the [summation solution](sum_range.f90).

```text
Loop sum: 325
Formula sum: 325
Odd sum: 169
```
