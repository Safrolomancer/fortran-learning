# Arrays exercises

## Temperature records

Initialize an array with `[18, 19, 20, 21, 22, 23]` °C and print its first and last elements. Use a section with a stride of 2 to take the second, fourth, and sixth readings. Their sum should be 63 °C. Allocate an array to hold just those readings in kelvin and convert them with one whole-array assignment. [Array sections example](../../lessons/05-arrays/array_sections.f90)

## Voltage measurements

Compute the count, minimum, maximum, mean, and sample standard deviation of `[9, 10, 10, 11]` mV. Expect a mean of 10 mV and a sample standard deviation of about 0.816497 mV. Repeat with four identical readings and check that the spread is zero. Extend the program to reject a sample count below two before allocating or computing statistics. [Measurement statistics example](../../lessons/05-arrays/measurement_statistics.f90)
