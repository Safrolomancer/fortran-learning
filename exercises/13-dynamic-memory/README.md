# Dynamic memory allocation exercises

Build the worked solutions with `./scripts/build_examples.sh 13-dynamic-memory`. They appear in `build/examples/exercises/13-dynamic-memory/`.

## Allocate a table

Read two integers between 0 and 10 on one line. Allocate a rank-two integer array with those extents and initialize every element to 1. For `2 3`, print `Shape = 2 x 3`, `Element count = 6`, and `Sum = 6` on separate lines. For `0 3`, expect shape `0 x 3` and zeros for the count and sum. [Worked solution](runtime_table.f90)

## Expand a list

Start with `[4, 7]` in an allocatable array. Allocate a temporary array with one extra slot, copy the old elements, append `9`, and transfer the allocation with `MOVE_ALLOC`. Print `Values = 4 7 9` and `Expanded allocated = F` on separate lines. [Worked solution](resize_list.f90)

## Replace an allocation in a subroutine

Allocate two integers and pass the array to an allocatable `INTENT(OUT)` dummy. Print the caller's allocation status before the call and the dummy's status on entry. Allocate three zeroes in the subroutine and print them after returning to the caller. Expect `Allocated before call = T`, `Allocated on entry = F`, and `New values = 0 0 0` on separate lines. [Worked solution](replace_values.f90)
