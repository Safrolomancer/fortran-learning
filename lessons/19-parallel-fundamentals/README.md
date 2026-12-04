# 17. Parallel Programming Fundamentals

A sequential loop executes iterations in order. The standard Fortran 2008 construct `do concurrent` specifies that iterations may execute in any order. Keep iterations independent and avoid reading values written by another iteration. The compiler can execute the loop serially, vectorize it, or parallelize it. `do concurrent` gives no guarantee of parallel execution. Build [independent loops](independent_loops.f90) with `gfortran -std=f2018 -O0` and with `-O2`, writing each with a separate `-o` path. Both should print the same results. [Module 19](../21-compiler-optimisation/) covers inspecting optimisation reports.

OpenMP uses directives beginning with `!$omp`. A `parallel` region runs on a team of threads. `parallel do` distributes loop iterations. Shared variables refer to the same storage. A private variable has a separate instance per thread, and the worksharing loop index is private. `default(none)` makes data-sharing decisions explicit for variables that require it. A `reduction(+:total)` starts with private additive accumulators and combines them with the original value.

Concurrent unsynchronized reads and writes to the same storage can race. A shared `count = count + 1` reads, adds, and writes, so two threads can lose an update. The example uses an atomic update, then a barrier so the reporting thread observes the finished count. A `critical` region can protect a larger block of statements. A barrier alone coordinates arrival and leaves earlier races unresolved. Set `OMP_NUM_THREADS` to request a team size, and use `omp_get_num_threads()` inside the region to observe the actual size. Runtime settings can limit the team.

Coarrays use images, each with its own local variables. Declare a scalar coarray with `integer :: slot[*]`. `this_image()` returns the one-based image index, and `num_images()` returns the count. `slot` denotes the local value and `slot[image]` selects a value on an image. `sync all` orders segments across all images, so the example completes all local writes before reading other images' values. Every image participates in both synchronizations.

## Build and test

```sh
./scripts/build_examples.sh 19-parallel-fundamentals
./scripts/test_examples.sh --openmp
./scripts/test_examples.sh --coarray=single
./scripts/test_examples.sh --coarray=lib
```

The optional switches build and test only the selected parallel examples. The default suite also covers the independent loops and mask examples. OpenMP is a separate API, enabled in GNU Fortran with `-fopenmp` and its runtime. Coarrays and basic image synchronization are part of Fortran 2008. Single-image coarrays need only `-fcoarray=single` with GNU Fortran. The multi-image GNU Fortran build in this repository uses OpenCoarrays with an MPI runtime and compiler and launcher wrappers. The scripts use `caf` and `cafrun` by default in library mode. Set `FC` and `CAFRUN` to the wrapper paths if needed. The test launches two images. [OpenMP specifications](https://www.openmp.org/specifications/) · [OpenCoarrays](https://github.com/sourceryinstitute/OpenCoarrays)

## Expected output

| Example | Lines in order |
| --- | --- |
| [Independent loops](independent_loops.f90) | `Values = 3 5 7 9`, `Results agree = T` |
| [Thread team](optional/openmp/thread_team.f90) | `Threads in team = 2` when the runtime creates two threads |
| [Parallel loop](optional/openmp/parallel_loop.f90) | `Squares = 1 4 9 16` |
| [Reduction](optional/openmp/reduction_total.f90) | `Total = 20` |
| [Synchronized counter](optional/openmp/synchronized_counter.f90) | `Completed updates = 2` with two threads |
| [Images](optional/coarray/image_values.f90) | `Images = 1`, `Total = 1` with one image. With two images, expect `Images = 2`, `Total = 3`. |

[Practice exercises](../../exercises/19-parallel-fundamentals/)
