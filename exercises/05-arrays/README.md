# Arrays exercises

**Objectives** Index and slice arrays, allocate from a known extent, and use whole-array arithmetic and reductions.

## Temperature records

Initialize an array with `[18, 19, 20, 21, 22, 23]` °C and print its first and last elements. Use a section with a stride of 2 to take the second, fourth, and sixth readings. Their sum should be 63 °C. Allocate an array to hold just those readings in kelvin and convert them with one whole-array assignment. [Array sections example](../../lessons/05-arrays/array_sections.f90)

## Voltage measurements

Compute the count, minimum, maximum, mean, and sample standard deviation of `[9, 10, 10, 11]` mV. Expect a mean of 10 mV and a sample standard deviation of about 0.816497 mV. Repeat with four identical readings and check that the spread is zero. Extend the program to reject a sample count below two before allocating or computing statistics. [Measurement statistics example](../../lessons/05-arrays/measurement_statistics.f90)

## Reference solution

Build from the repository root with `./scripts/build_examples.sh 05-arrays`. Run `./build/examples/exercises/05-arrays/temperature_records` to check the [temperature records solution](temperature_records.f90).

```text
First and last in deg C: 18 23
Selected in deg C: 19 21 23
Sum in deg C: 63
Selected in K: 292.15 294.15 296.15
```

See the [masked array lesson](../../lessons/05-arrays/masked_arrays.f90) for selecting positions by value with `WHERE`, `PACK`, and `UNPACK`.
