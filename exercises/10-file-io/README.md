# File handling exercises

**Objectives** Read and write formatted records, validate input before creating output, and check status values.

## Read and write formatted records

Create the example input from the compilation guide. Check that the output has four scores, a minimum of 6, a maximum of 9, and a mean of 7.5. Append `5,10` and check that the mean becomes 8. Use a new path for each output. [Example input and commands](../../docs/COMPILATION_GUIDE.md#run-the-formatted-file-io-example)

## Validation and text output

Try a missing file, an extra comma, a blank score, and a score above 100. Expect an open error for the missing file and a line number in diagnostics for invalid records. Confirm that each failure leaves the requested output path unused. Add a plain-text report with one labelled result per line and check `iostat` for opening, writing, and closing it. [File I/O notes](../../docs/FORTRAN_SYNTAX.md#formatted-file-io)

## Reference solution

Use the [CSV lesson source](../../lessons/10-file-io/summarize_scores.f90) for the formatted record and input validation exercises. The test suite checks the original and extended fixtures, malformed records, and protection of an existing output file.
