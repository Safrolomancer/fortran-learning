# Pointers exercises

Build the worked solutions with `./scripts/build_examples.sh 14-pointers`. They appear in `build/examples/exercises/14-pointers/`.

## Select a target

Read an integer and use it to select one of two integer targets. Start with a disassociated pointer and check `ASSOCIATED` before reading through it. For `1`, print `Selected = 11`. For `2`, print `Selected = 22`. For `3`, print `No target selected.`. [Worked solution](select_target.f90)

## Edit an array section

Set up the target array `[1, 2, 3, 4]` and point to its last two elements. Assign `[30, 40]` through the pointer. Expect `Tail = 30 40` and `Values = 1 2 30 40` on separate lines. [Worked solution](edit_slice.f90)

## Keep an alias within the target's lifetime

Declare a pointer and its temporary target inside a `BLOCK` so both names are local to the block. Query the pointer after initializing it with `NULLIFY`, associate it with the temporary value, then disassociate it before leaving the block. Expect `Associated on entry = F`, `Value in block = 30`, and `Associated before exit = F` on separate lines. [Worked solution](block_target.f90)
