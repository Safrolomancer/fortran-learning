# Fortran Learning Journey

I am a Software Systems Development student learning Fortran through small, runnable programs. My interest in IBM and the history of computing drew me to the language. I also want to understand how Fortran is used in aerospace engineering so I can explore those applications in the future. [IBM history of Fortran](https://www.ibm.com/history/fortran)

## Repository structure

- [`lessons/`](lessons/) contains runnable Fortran examples.
- [`exercises/`](exercises/) contains practice prompts, reference solutions, and my original introduction program.
- [`docs/`](docs/) contains language notes and references.
- [`scripts/`](scripts/) contains the build and test commands.
- [`LEARNING_LOG.md`](LEARNING_LOG.md) records what I have personally studied and completed.

## Learning roadmap

Follow roadmap topics 00–20 in order. Topic 00 uses the compilation guide. Topics 01–04 share their numbers with their directories. Topic 05 spans directories 05–07 for arrays, vectors, and matrices. For topics 06–20, add two to the topic number to get the directory prefix. Build commands take directory names, so roadmap topic 12 uses `./scripts/build_examples.sh 14-pointers`. The roadmap lists available materials, and the learning log records personal progress. [Learning log](LEARNING_LOG.md) · [GitHub milestones](https://github.com/Safrolomancer/fortran-learning/milestones)

| Topic | Materials | Main concepts |
| --- | --- | --- |
| 00. Development Environment | [Compilation guide](docs/COMPILATION_GUIDE.md) | Install a compiler and run the first build. |
| 01. Fortran Fundamentals | [Lessons](lessons/01-fundamentals/), [exercises](exercises/01-fundamentals/) | Declarations, basic types, input, and formatted output. |
| 02. Operators and Mathematical Functions | [Lessons](lessons/02-mathematics/), [exercises](exercises/02-mathematics/) | Expressions, intrinsics, integer and real kinds, and conversion. |
| 03. Conditional Statements | [Lessons](lessons/03-conditions/), [exercises](exercises/03-conditions/) | Branching, logical expressions, and validation. |
| 04. Loops and Iterations | [Lessons](lessons/04-loops/), [exercises](exercises/04-loops/) | Counted loops, iteration, and nested loops. |
| 05. Arrays and Matrices | [Array lessons](lessons/05-arrays/), [array exercises](exercises/05-arrays/), [vector lessons](lessons/06-vectors/), [vector exercises](exercises/06-vectors/), [matrix lesson](lessons/07-matrices/), [matrix exercises](exercises/07-matrices/) | Array sections, masks, packing, shape changes, vectors, and matrix products. |
| 06. Functions and Subroutines | [Lesson](lessons/08-procedures/), [exercises](exercises/08-procedures/) | Procedure interfaces, argument intent, and return values. |
| 07. Modules | [Lesson](lessons/09-modules/), [exercises](exercises/09-modules/) | Module interfaces and separate compilation. |
| 08. File Input and Output | [Lesson](lessons/10-file-io/), [exercises](exercises/10-file-io/) | Formatted files, input checks, and status handling. |
| 09. Strings and Characters | [Lessons](lessons/11-strings/), [exercises](exercises/11-strings/) | Character lengths, substrings, concatenation, and comparison. |
| 10. Derived Types | [Lessons](lessons/12-derived-types/), [exercises](exercises/12-derived-types/) | Records, component access, constructors, and bindings. |
| 11. Dynamic Memory Allocation | [Lessons](lessons/13-dynamic-memory/), [exercises](exercises/13-dynamic-memory/) | Allocatable arrays, scope, and ownership transfer. |
| 12. Pointers | [Lessons](lessons/14-pointers/), [exercises](exercises/14-pointers/) | Association, aliasing, array sections, and target lifetime. |
| 13. Error Handling | [Lessons](lessons/15-error-handling/), [exercises](exercises/15-error-handling/) | I/O status, allocation errors, validation, and termination. |
| 14. Object-Oriented Programming | [Lessons](lessons/16-object-oriented-programming/), [exercises](exercises/16-object-oriented-programming/) | Encapsulation, polymorphic dispatch, inheritance, and finalization. |
| 15. Generic Interfaces | [Lessons](lessons/17-generic-interfaces/), [exercises](exercises/17-generic-interfaces/) | Generic overloads, operators, assignment, and callbacks. |
| 16. Advanced Modern Fortran | [Lessons](lessons/18-advanced-modern-fortran/), [exercises](exercises/18-advanced-modern-fortran/) | Modern procedures, C interoperability, IEEE arithmetic, and submodules. |
| 17. Parallel Programming Fundamentals | [Lessons](lessons/19-parallel-fundamentals/), [exercises](exercises/19-parallel-fundamentals/) | Independent iterations, OpenMP threads, and coarray images. |
| 18. Debugging and Testing | [Lessons](lessons/20-debugging-and-testing/), [exercises](exercises/20-debugging-and-testing/) | Compiler diagnostics, runtime checks, and layered tests. |
| 19. Compiler Optimisation | [Lessons](lessons/21-compiler-optimisation/), [exercises](exercises/21-compiler-optimisation/) | Build profiles, timing, locality, and vectorization. |
| 20. Fortran Best Practices | [Lessons](lessons/22-best-practices/), [exercises](exercises/22-best-practices/) | Explicit contracts, memory ownership, portability, and maintainable APIs. |

## Development environment

I use GNU Fortran and Bash on macOS with Apple Silicon, with Visual Studio Code and the Modern Fortran extension. The scripts use GNU compiler flags and target Fortran 2018. They run with GNU Fortran 15.2.0 on macOS and with the Ubuntu 24.04 GNU Fortran package in GitHub Actions. [Compilation guide](docs/COMPILATION_GUIDE.md) · [GitHub Actions workflow](.github/workflows/fortran.yml)

## Build and test

Run these commands from the repository root.

```sh
gfortran --version
./scripts/build_examples.sh
./build/examples/lessons/01-fundamentals/hello_world
./scripts/test_examples.sh
./scripts/test_examples.sh --release
./scripts/test_diagnostics.sh
```

The default debug build writes executables to `build/examples/`. Release builds use `-O2` and write to `build/release/`. Pass a directory, such as `./scripts/build_examples.sh 11-strings`, to build its lessons and exercises. The test scripts check executable output, exit statuses, and expected diagnostics. [Compilation guide](docs/COMPILATION_GUIDE.md)

## Optional parallel programming

```sh
./scripts/test_examples.sh --openmp
./scripts/test_examples.sh --coarray=single
./scripts/test_examples.sh --coarray=lib
```

`DO CONCURRENT` and coarrays are standard Fortran. OpenMP is a separate API supported by GNU Fortran with `-fopenmp` and the GNU OpenMP runtime. Single-image coarrays need only GNU Fortran. Multi-image testing requires OpenCoarrays with MPI and uses `caf` and `cafrun` by default. [Parallel programming lesson](lessons/19-parallel-fundamentals/)

## Language notes

- [Fortran syntax](docs/FORTRAN_SYNTAX.md)
- [Operators and mathematical functions](docs/MATHEMATICAL_FORMULAS.md)
- [Numerical precision](docs/NUMERICAL_PRECISION.md)
- [Language and compiler references](docs/REFERENCES.md)
