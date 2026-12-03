# Fortran Learning Journey

I am a Software Systems Development student learning modern Fortran. My interest in IBM and the history of computing drew me to the language. Here I practise writing, compiling, and testing small Fortran programs one topic at a time. [IBM history of Fortran](https://www.ibm.com/history/fortran)

## Repository structure

- [`lessons/`](lessons/) contains runnable Fortran examples.
- [`exercises/`](exercises/) contains practice prompts, worked solutions, and my original introduction program.
- [`docs/`](docs/) contains language notes and references.
- [`scripts/`](scripts/) contains the build and test commands.
- [`LEARNING_LOG.md`](LEARNING_LOG.md) records the first steps in this learning journey.

## Learning roadmap

Materials are available for topics 00–19. Topics 20–20 are planned. The numeric lesson directories continue in file order because some roadmap topics use more than one directory. [GitHub milestones](https://github.com/Safrolomancer/fortran-learning/milestones)

| Topic | Materials |
| --- | --- |
| 00. Development Environment | [Compilation guide](docs/COMPILATION_GUIDE.md) |
| 01. Fortran Fundamentals | [Lessons](lessons/01-fundamentals/), [exercises](exercises/01-fundamentals/) |
| 02. Operators and Mathematical Functions | [Lessons](lessons/02-mathematics/), [exercises](exercises/02-mathematics/) |
| 03. Conditional Statements | [Lessons](lessons/03-conditions/), [exercises](exercises/03-conditions/) |
| 04. Loops and Iterations | [Lessons](lessons/04-loops/), [exercises](exercises/04-loops/) |
| 05. Arrays and Matrices | [Array lessons](lessons/05-arrays/), [array exercises](exercises/05-arrays/), [vector lessons](lessons/06-vectors/), [vector exercises](exercises/06-vectors/), [matrix lesson](lessons/07-matrices/), [matrix exercises](exercises/07-matrices/) |
| 06. Functions and Subroutines | [Lesson](lessons/08-procedures/), [exercises](exercises/08-procedures/) |
| 07. Modules | [Lesson](lessons/09-modules/), [exercises](exercises/09-modules/) |
| 08. File Input and Output | [Lesson](lessons/10-file-io/), [exercises](exercises/10-file-io/) |
| 09. Strings and Characters | [Lessons](lessons/11-strings/), [exercises](exercises/11-strings/) |
| 10. Derived Types | [Lessons](lessons/12-derived-types/), [exercises](exercises/12-derived-types/) |
| 11. Dynamic Memory Allocation | [Lessons](lessons/13-dynamic-memory/), [exercises](exercises/13-dynamic-memory/) |
| 12. Pointers | [Lessons](lessons/14-pointers/), [exercises](exercises/14-pointers/) |
| 13. Error Handling | [Lessons](lessons/15-error-handling/), [exercises](exercises/15-error-handling/) |
| 14. Object-Oriented Programming | [Lessons](lessons/16-object-oriented-programming/), [exercises](exercises/16-object-oriented-programming/) |
| 15. Generic Interfaces | [Lessons](lessons/17-generic-interfaces/), [exercises](exercises/17-generic-interfaces/) |
| 16. Advanced Modern Fortran | [Lessons](lessons/18-advanced-modern-fortran/), [exercises](exercises/18-advanced-modern-fortran/) |
| 17. Parallel Programming Fundamentals | [Lessons](lessons/19-parallel-fundamentals/), [exercises](exercises/19-parallel-fundamentals/) |
| 18. Debugging and Testing | [Lessons](lessons/20-debugging-and-testing/), [exercises](exercises/20-debugging-and-testing/) |
| 19. Compiler Optimisation | [Lessons](lessons/21-compiler-optimisation/), [exercises](exercises/21-compiler-optimisation/) |
| 20. Fortran Best Practices | Planned |

## Development environment

I use GNU Fortran and Bash on macOS with Apple Silicon, with Visual Studio Code and the Modern Fortran extension. The scripts compile with the Fortran 2018 standard, compiler warnings, and runtime checks. GitHub Actions runs the lesson and exercise tests on Ubuntu. [Compilation guide](docs/COMPILATION_GUIDE.md), [GitHub Actions workflow](.github/workflows/fortran.yml)

## Build and test

Run these commands from the repository root.

```sh
gfortran --version
./scripts/build_examples.sh
./build/examples/lessons/01-fundamentals/hello_world
./scripts/test_examples.sh
```

The build script writes executables to `build/examples/`. To build one topic, pass its directory name, such as `./scripts/build_examples.sh 11-strings`. The test script rebuilds the examples and checks their output and error handling. See the [compilation guide](docs/COMPILATION_GUIDE.md) for individual files and modules.

## Language notes

- [Fortran syntax](docs/FORTRAN_SYNTAX.md)
- [Operators and mathematical functions](docs/MATHEMATICAL_FORMULAS.md)
- [Numerical precision](docs/NUMERICAL_PRECISION.md)
- [Language and compiler references](docs/REFERENCES.md)
