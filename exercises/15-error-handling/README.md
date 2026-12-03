# Error handling exercises

Build the worked solutions with `./scripts/build_examples.sh 15-error-handling`. They appear in `build/examples/exercises/15-error-handling/`.

## Read a level

Use one list-directed integer read with `IOSTAT` and `IOMSG`. Accept a level from 1 through 5. For `3`, expect `Level = 3` and exit status 0. At end of input, expect `No level was supplied.` and status 1. For `bad`, expect a diagnostic starting with `Invalid integer.` and status 2. For `6` or `/`, expect `Level must be from 1 to 5.` and status 3. The slash can terminate list-directed input without assigning a value, so initialize the variable before reading. [Worked solution](read_level.f90)

## Create a text file

Take a path argument and use `STATUS='NEW'` to open an output file. Check the status after opening, writing, and closing. For an unused path, expect `Note created.` and the line `Fortran practice` in the file. Repeat with the same path and expect a nonzero exit status, a diagnostic starting with `Could not create note.`, and the same contents in the original file. [Worked solution](create_note.f90)

## Handle an unallocated buffer

Attempt to deallocate an unallocated integer array with `STAT` and `ERRMSG`. Report the error, allocate a one-element buffer and then release it, guarding the final deallocation with `ALLOCATED`. Expect a diagnostic beginning with `Deallocation failed.` followed by `Buffer allocated = F` on a separate line. [Worked solution](release_buffer.f90)
