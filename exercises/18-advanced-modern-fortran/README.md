# Advanced modern Fortran exercises

Build the solutions with `./scripts/build_examples.sh 18-advanced-modern-fortran`.

## Report a value by type

Accept a `class(*)` argument and specialize it with `select type`. Try the integer 5, the string `draft`, and a logical value. Expect `Integer = 5`, `Text = draft`, and `Unsupported type`. [Worked solution](report_value.f90)

## Publish a pending allocation

Create a pending `integer(int64)` array with values 100 and 200 and a current allocation with one value. Transfer ownership without copying the elements. Expect `Pending allocated = F` and `Current sum = 300`. [Worked solution](transfer_buffer.f90)

## Offset a strided section

Write a pure subroutine with an assumed-shape array and optional increment. Start with `[1, 2, 3, 4, 5]`. Apply the default increment of 1 to elements 2 and 4, then increment only the first element by 3. Expect `Updated = 4 3 3 5 5`. [Worked solution](offset_section.f90)
