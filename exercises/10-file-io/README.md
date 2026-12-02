# File handling exercises

## Read and write formatted records

Create the example input from the compilation guide. Check that the output has four scores, a minimum of 6, a maximum of 9, and a mean of 7.5. Append `5,10` and check that the mean becomes 8. Use a new path for each output. [Example input and commands](../../docs/COMPILATION_GUIDE.md#run-the-formatted-file-io-example)

## Validation and text output

Try a missing file, an extra comma, a blank score, and a score above 100. Confirm that invalid records identify the line and that no output is created. Add a plain-text report with one labelled result per line and check `iostat` for opening, writing, and closing it. [File I/O notes](../../docs/FORTRAN_SYNTAX.md#formatted-file-io)
