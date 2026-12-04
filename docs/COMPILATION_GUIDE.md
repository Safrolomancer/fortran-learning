# Compiling and testing with GNU Fortran

Run these commands from the repository root. The scripts use Bash and GNU Fortran.

On macOS with Homebrew, install GNU Fortran with `brew install gcc`. On Ubuntu 24.04, run `sudo apt-get update` and `sudo apt-get install gfortran`. Use `gfortran --version` to confirm that the executable is on your path. [Homebrew GCC formula](https://formulae.brew.sh/formula/gcc) · [Ubuntu CI setup](../.github/workflows/fortran.yml)

## Compile one example

```sh
gfortran --version
mkdir -p build
gfortran -std=f2018 -Wall -Wextra -fcheck=all \
    lessons/02-mathematics/unit_conversion.f90 -o build/unit_conversion
printf '1000\n100\n' | ./build/unit_conversion
```

The sample converts 1000 m to 1 km and 100 °C to 212 °F.

| Flag | Purpose |
| --- | --- |
| `-std=f2018` | Check against the Fortran 2018 dialect |
| `-Wall -Wextra` | Enable groups of compiler warnings |
| `-fcheck=all` | Enable runtime checks including array bounds |
| `-o FILE` | Set the executable path |
| `-J DIR` | Write compiled module interfaces to `DIR` and include it in the module search path |

Compiler warnings and runtime checks catch some language and program errors. Numerical tests check whether the program computes the intended results. [GNU Fortran compiler options](https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gfortran/Option-Index.html)

## Compile a module and driver separately

Compile the module before any source that imports it. GNU Fortran produces an object file for linking and a `.mod` interface file for compilation of the driver.

```sh
mkdir -p build/angles
gfortran -std=f2018 -Wall -Wextra -fcheck=all -J build/angles -c \
    lessons/09-modules/angle_math.f90 -o build/angles/angle_math.o
gfortran -std=f2018 -Wall -Wextra -fcheck=all -I build/angles -c \
    lessons/09-modules/angle_report.f90 -o build/angles/angle_report.o
gfortran build/angles/angle_report.o build/angles/angle_math.o -o build/angles/angle_report
./build/angles/angle_report
```

Compile the module and driver with the same compiler version. If the driver cannot read the `.mod` file, check the compilation order and the path passed to `-I`. After changing a module interface, recompile the dependent sources and link the updated objects.

## Use the repository scripts

```sh
./scripts/build_examples.sh
./scripts/build_examples.sh 11-strings
./scripts/build_examples.sh --release 21-compiler-optimisation
./scripts/test_examples.sh
./scripts/test_examples.sh --release
./scripts/test_diagnostics.sh
```

The default debug build uses `-g -O0 -fcheck=all -fbacktrace`. The release build uses `-O2`. Both use `-std=f2018 -Wall -Wextra`. Artifacts go to `build/examples/` and `build/release/` respectively, preserving the lesson and exercise directory layout. Compiled module interfaces are isolated by executable under each build's `.modules/` directory. Programs that use multiple sources list the defining modules first, followed by submodule implementations and the driver.

The main test script compiles its selected build and checks expected program output and errors. The independent diagnostics script checks purposeful compiler and runtime failures. Set `FC` if the GNU Fortran executable has a different name, for example `FC=gfortran-15 ./scripts/test_examples.sh`. The examples are verified with GNU Fortran 15.2.0 on macOS and via GitHub Actions on Ubuntu 24.04. Compiler support for Fortran 2018, parameterized derived types, and IEEE features can vary. [Advanced feature notes](../lessons/18-advanced-modern-fortran/) · [Build workflow](../.github/workflows/fortran.yml)

## Build optional parallel examples

```sh
./scripts/build_examples.sh --openmp
./scripts/test_examples.sh --openmp
./scripts/test_examples.sh --coarray=single
./scripts/test_examples.sh --coarray=lib
```

The optional switches select a separate suite and a corresponding build directory under `build/`. You can put `--release` before an optional switch for an optimised parallel build in a separate directory. GNU Fortran links its OpenMP runtime with `-fopenmp`. The coarray switches select single-image execution via `-fcoarray=single`, or library-backed execution via `-fcoarray=lib`. For library mode, install OpenCoarrays and MPI and use their compatible GNU Fortran wrapper and launcher. On Ubuntu 24.04, the CI workflow installs `libopenmpi-dev` and `libcoarrays-openmpi-dev` and runs `FC=caf.openmpi CAFRUN=cafrun.openmpi ./scripts/test_examples.sh --coarray=lib`. It launches two images. [Parallel examples](../lessons/19-parallel-fundamentals/)

## Run the formatted file I/O example

```sh
./scripts/build_examples.sh
score_dir=$(mktemp -d build/scores.XXXXXX)
printf 'id,score\n1,6\n2,7.5\n3,9\n4,7.5\n' > "$score_dir/scores.csv"
./build/examples/lessons/10-file-io/summarize_scores "$score_dir/scores.csv" "$score_dir/summary.csv"
cat "$score_dir/summary.csv"
```

Each run gets a fresh directory because the example uses `STATUS='NEW'` to protect existing output files. The program accepts a header `id,score` and unquoted data records of at most 128 characters with positive integer IDs and finite scores from 0 to 100. The summary contains a count of 4, minimum of 6, maximum of 9, and mean of 7.5.
