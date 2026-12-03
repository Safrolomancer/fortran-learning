# Generic interface exercises

Build the solutions with `./scripts/build_examples.sh 17-generic-interfaces`.

## Get the first item

Use one generic name for a function that takes a nonempty integer array and a function that takes a nonempty character string. Given `[4, 8]` and `'Fortran'`, expect `First integer = 4` and `First character = F`. [Worked solution](first_value.f90)

## Offset whole arrays

Overload a name with two elemental functions. Add 2 to each integer and 0.5 to each real value. Call the generic with two whole-array expressions. Expect `Integers = 3 4 5` and `Reals = 1.5 2.5`. [Worked solution](elemental_offset.f90)

## Combine tags with an operator

Define `.join.` for two short tags. Trim padding before joining them with a hyphen. With `unit` and `1`, expect `Tag = unit-1`. [Worked solution](combine_tags.f90)
