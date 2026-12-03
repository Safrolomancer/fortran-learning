# Compiling and testing with GNU Fortran

Run these commands from the repository root. The scripts use Bash and GNU Fortran.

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
./scripts/test_examples.sh
```

`build_examples.sh` compiles the examples under `build/examples/` using the same directory layout as `lessons/` and `exercises/`. Pass a topic directory name to compile only that topic's lessons and exercises. The test script rebuilds the full suite and checks its output and error handling.

Set `FC` if the GNU Fortran executable has a different name. For example, run `FC=gfortran-15 ./scripts/test_examples.sh`. GitHub Actions runs the lesson and exercise suite on Ubuntu. [Build workflow](../.github/workflows/fortran.yml)

## Run the formatted file I/O example

```sh
./scripts/build_examples.sh
printf 'id,score\n1,6\n2,7.5\n3,9\n4,7.5\n' > build/scores.csv
./build/examples/lessons/10-file-io/summarize_scores build/scores.csv build/score-summary.csv
cat build/score-summary.csv
```

Choose an unused output path for each run. The example creates the output after validating all input records.
