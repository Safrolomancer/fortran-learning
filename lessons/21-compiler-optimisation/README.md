# 19. Compiler Optimisation

Compilation produces object code. Compiling a module also writes a compiler-specific `.mod` file for sources that import the module. Linking uses object files and libraries to resolve references and produce an executable. The GNU Fortran driver supplies the Fortran runtime when linking.

Debug builds use `-g -O0 -fcheck=all -fbacktrace` to support inspection and detect runtime errors. Release builds here use `-O2` and the same warning flags. GNU's `-O0` disables most optimisation, `-O1` enables basic passes, `-O2` enables more passes including vectorization on supported targets, and `-O3` adds more aggressive transformations. Measure your own workload to choose a level. The repository keeps standard floating-point behavior by leaving fast-math options disabled. [GNU GCC 15.2 optimisation options](https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Optimize-Options.html)

Fortran array elements are stored in column-major order, with the leftmost index varying fastest. In a rank-two array, keeping the first index in the inner loop usually improves locality for contiguous arrays. The benchmark visits all the same elements with two loop orders. The compiler can change the emitted loop structure, so the timings reflect the machine code from that particular build.

Use `cpu_time` for processor time and `system_clock` for elapsed wall time. Convert the difference of the wall-clock ticks using the reported tick rate. Keep setup and printing outside the timed interval, check the computed results, and compare several runs. Timing depends on hardware, compiler version, compilation flags, current load, and workload. The benchmark is short enough to assume the wall-clock counter does not wrap during the run.

Vectorization lets a single instruction operate on multiple data elements. Independent contiguous iterations are common candidates. Check GNU's `-fopt-info-vec-all` report for optimized or missed loops. A strided section passed to a `contiguous` dummy can require a packed temporary and copy-back. GNU can warn with `-Warray-temporaries` at compile time or `-fcheck=array-temps` at runtime. A regular assumed-shape dummy can accept a strided section directly. [GNU GCC optimisation reports](https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Developer-Options.html)

## Build and inspect

```sh
./scripts/build_examples.sh --debug 21-compiler-optimisation
./scripts/build_examples.sh --release 21-compiler-optimisation
mkdir -p build/optimisation
gfortran -std=f2018 -O2 -J build/optimisation -fopt-info-vec-all \
    -c lessons/21-compiler-optimisation/support/vector_kernel.f90 -o build/optimisation/vector_kernel.o
gfortran -std=f2018 -O2 -I build/optimisation \
    -c lessons/21-compiler-optimisation/vector_demo.f90 -o build/optimisation/vector_demo.o
gfortran build/optimisation/vector_demo.o build/optimisation/vector_kernel.o -o build/optimisation/vector_demo
./build/optimisation/vector_demo
```

For a timing comparison that isolates each optimisation level, build with identical options except for `-O` and run each binary several times.

```sh
for level in 0 1 2 3; do
    gfortran -std=f2018 -O"$level" -J build/optimisation \
        lessons/21-compiler-optimisation/support/loop_kernels.f90 \
        lessons/21-compiler-optimisation/loop_benchmark.f90 -o "build/optimisation/loop-O$level"
    "build/optimisation/loop-O$level"
done
```

## Example measurements

Measured with GNU Fortran 15.2.0 on an Apple M4 running macOS 15.7.9 (arm64). Each run updated a 1,024 by 1,024 `real64` array over 24 passes per loop order. The table gives medians of three runs in seconds. Each timing binary used `-std=f2018` and the indicated optimisation level.

| Level | Column CPU | Column wall | Row CPU | Row wall |
| --- | ---: | ---: | ---: | ---: |
| `-O0` | 0.025781 | 0.025919 | 0.092903 | 0.094137 |
| `-O1` | 0.006534 | 0.006538 | 0.120149 | 0.125757 |
| `-O2` | 0.006549 | 0.006630 | 0.108773 | 0.109372 |
| `-O3` | 0.003732 | 0.003767 | 0.108686 | 0.109017 |

The same host's vectorization report for the separate `add_one` example reported that vectorization was not worthwhile at `-O2` and reported 16-byte vectors for the loop at `-O3`.

## Expected output

| Example | Expected result |
| --- | --- |
| [Column order](column_order.f90) | `First column = 1 2`, `First row = 1 3 5`, `Element order = 1 2 3 4 5 6` |
| [Clock availability](clock_resolution.f90) | `Wall clock available = T` and `CPU timer available = T` on the tested hosts |
| [Loop benchmark](loop_benchmark.f90) | CPU and wall seconds vary. Both the column-order and row-order checksums equal `314572800`. |
| [Vector kernel](vector_demo.f90) | `Values = 2.0 3.0 4.0` |
| [Array temporary](array_temporary.f90) | `Section contiguous = F`, then `Updated = 11 2 13 4 15 6`. The debug build can also report the temporary on standard error. |

[Practice exercises](../../exercises/21-compiler-optimisation/)
