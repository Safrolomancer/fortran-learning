# 13. Error Handling

Use `IOSTAT=` with I/O statements to inspect the outcome. Zero means success, and positive values indicate errors. Compare end conditions with `IOSTAT_END` and `IOSTAT_EOR` from `ISO_FORTRAN_ENV`. The latter applies to nonadvancing input. Add `IOMSG=` to capture a processor-generated diagnostic on a nonzero status. Check the status before using input data or a file unit returned by `OPEN`.

Use `STAT=` and `ERRMSG=` for `ALLOCATE` and `DEALLOCATE`. Zero means success. On failure, handle the status and use the diagnostic if needed. The examples trigger errors with repeated allocation or deallocation of an unallocated variable so they can be run with small arrays.

Validate the form and range of user input separately. Successful conversion can still yield an out-of-range value. A bounded nonadvancing read can detect a record that fills the entire buffer, allowing the program to reject it before parsing a partial value.

`STOP` initiates normal termination and `ERROR STOP` initiates error termination. Integer stop codes are available to the invoking environment with GNU Fortran. The Fortran 2018 specifier `QUIET=.TRUE.` suppresses the stop code and exception summary, so a program can print its own diagnostic to `ERROR_UNIT` before terminating. GNU Fortran may also print an error backtrace. The test script sets `GFORTRAN_ERROR_BACKTRACE=0` to make diagnostic checks reproducible. [WG5 Fortran 2018 changes](https://wg5-fortran.org/N2151-N2200/ISO-IECJTC1-SC22-WG5_N2161_The_New_Features_of_Fortran_2018.pdf) · [GNU Fortran runtime setting](https://gcc.gnu.org/onlinedocs/gfortran/GFORTRAN_005fERROR_005fBACKTRACE.html)

Run `./scripts/build_examples.sh 15-error-handling` from the repository root. Executables are in `build/examples/lessons/15-error-handling/`. For a multi-record file example, see [formatted file I/O](../10-file-io/).

## Expected output

[`read_status`](read_status.f90) reads an eight-column integer field. With input `12`, it prints `Integer = 12`. On end of input, it prints `Reached end of input.` and exits successfully. With `oops`, it exits with status 1 and prints `Could not read integer.` followed by the runtime diagnostic.

[`validate_count`](validate_count.f90) accepts decimal digits surrounded by optional blanks in a line of at most 64 characters. Input ` 12 ` prints `Accepted count = 12`. A blank line or `2 3` produces `Use decimal digits only.`. Input `21` produces `Count must be from 1 to 20.`. A value too large for the integer type produces `Count is too large for an integer.`. A record of 65 characters or more produces `Use at most 64 characters.`. End of input produces `Expected a line of input.`. Each rejection exits with status 1.

[`allocation_errors`](allocation_errors.f90)

```text
Allocated size = 2
Repeated allocation failed. <runtime diagnostic>
Allocated after cleanup = F
```

[`file_errors`](file_errors.f90) takes a path argument and reads the first 80-character field. A file starting with `Study Fortran` yields `First line = Study Fortran`. An empty file yields `Input file is empty.`. A missing file produces a nonzero exit status and a message starting with `Could not open input file.`.

[`termination_status`](termination_status.f90) takes one argument. With `success`, expect `Finished normally.` and exit status 0. With `failure`, expect `Stopped with an error.` on standard error and exit status 2.

[Practice exercises](../../exercises/15-error-handling/)
