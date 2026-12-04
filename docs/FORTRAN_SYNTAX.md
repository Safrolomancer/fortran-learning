# Fortran syntax

## Program structure and types

Enclose a main program in `program name` and `end program name`. The `.f90` files here use free-form source. Identifiers are case insensitive. Start a comment with `!` and end a continued line with `&`. Use `implicit none` to require explicit variable declarations.

| Type | Example | Typical role |
| --- | --- | --- |
| `integer` | `integer :: sample_count` | Counts, indices, and status values |
| `real(real64)` | `real(real64) :: pressure_kpa` | Measured or computed quantities |
| `logical` | `logical :: valid = .true.` | Conditions |
| `character(len=32)` | `character(len=32) :: station` | Text |
| `complex(real64)` | `complex(real64) :: z` | Pairs of real and imaginary components |

Import `real64` from `iso_fortran_env`. An object declared with `parameter` is a named constant. Within a procedure, a local variable initialized in its declaration has implicit `save` and retains its value across calls. Use an executable assignment when you want to reset it on each call. [Fortran-lang variables guide](https://fortran-lang.org/learn/quickstart/variables/)

A complex value contains a real and an imaginary component of the object's kind. The default-kind literal `(3.0, 4.0)` has magnitude 5. Use `real(z, kind=kind(z))` to extract the real part without narrowing, `aimag(z)` for the imaginary part, and `abs(z)` for the magnitude. For complex vectors, `dot_product(a, b)` conjugates the first vector. [Data types example](../lessons/01-fundamentals/data_types.f90) · [Numerical precision](NUMERICAL_PRECISION.md)

## Reading, branching, and looping

```fortran
program readings
    use iso_fortran_env, only: real64
    use ieee_arithmetic, only: ieee_is_finite, ieee_quiet_nan, ieee_value
    implicit none

    integer, parameter :: sample_count = 3
    integer :: i, status
    real(real64) :: value_c, total_c

    total_c = 0.0_real64
    do i = 1, sample_count
        value_c = ieee_value(0.0_real64, ieee_quiet_nan)
        read (*, *, iostat=status) value_c
        if (status /= 0) error stop 'Expected a finite reading.'
        if (.not. ieee_is_finite(value_c)) error stop 'Expected a finite reading.'
        total_c = total_c + value_c
    end do
    print '(a,f7.2,a)', 'Mean: ', total_c / real(sample_count, real64), ' deg C'
end program readings
```

With `4`, `6`, and `11` on separate input lines, the mean is `7.00` °C. The first `*` in `read (*, *)` selects standard input and the second uses list-directed parsing. `iostat` is zero on successful reading. Checking for a finite value also catches a null assignment such as a lone slash when the variable starts as NaN.

The output format uses `A` for text and `F7.2` for a seven-character fixed-point field with two decimal places. `I0` uses enough space for an integer. A field that is too narrow for a number can print asterisks.

Use `if ... then` for relational tests, `select case` for discrete choices such as operator strings, and `do` for counted loops. Use `.and.`, `.or.`, and `.not.` with logical operands. Use `.eqv.` and `.neqv.` to test whether logical values agree or differ. Operand evaluation can occur in either order, and the compiler can skip evaluations. Check I/O status in a separate statement before using an input variable. Apply the same pattern to guards for division and array subscripts. [Fortran-lang control flow guide](https://fortran-lang.org/learn/quickstart/operators_control_flow/)

## One-dimensional arrays

Declare a five-element array with `real(real64) :: samples(5)` and initialize it with an array constructor in brackets. Indices start at 1 unless a different lower bound is declared. The section `samples(1:5:2)` selects elements 1, 3, and 5.

Use `real(real64), allocatable :: converted(:)` with `allocate(converted(size(samples)))` for storage sized at run time. In `converted = samples + 273.15_real64`, addition applies to every element. Use `size`, `sum`, `minval`, and `maxval` for reductions and array properties. [Arrays lesson](../lessons/05-arrays/)

## Masked array operations

`where (mask)` assigns to elements where a conformable logical array is true. An `elsewhere` branch assigns to the remaining elements. `pack(values, mask)` collects the true positions into a rank-one array in array element order. `unpack(selected, mask, 0)` takes successive values from that vector at true positions and fills the remaining positions with zero. Here the vector needs at least `count(mask)` elements. The mask determines the result's shape. [Masked arrays example](../lessons/05-arrays/masked_arrays.f90)

`FORALL` was introduced in Fortran 95 and became obsolescent in Fortran 2018. It still appears in older code. For example, with `i` declared as an integer, `forall (i=1:size(values)) doubled(i) = 2*values(i)` assigns over the specified indices. Use `doubled = 2*values` for this operation. For loops with independent iterations, consider `do concurrent`. When modernizing a `FORALL` that reads elements which it also assigns, preserve the original values, for example with an array expression or a snapshot of the input. [WG5 Fortran 2018 changes, section 5.33.4](https://wg5-fortran.org/N2151-N2200/ISO-IECJTC1-SC22-WG5_N2161_The_New_Features_of_Fortran_2018.pdf) · [Independent iterations](../lessons/19-parallel-fundamentals/)

## Two-dimensional arrays

In `integer :: a(2, 3)`, the first subscript selects a row and the second selects a column. Fortran array element order advances the first subscript fastest, so `reshape([1, 4, 2, 5, 3, 6], [2, 3])` fills the columns in order. `a(1, :)` selects the first row and `a(:, 1)` selects the first column. Use `shape(a)` to get both extents and `size(a, 2)` to get the number of columns.

Use `spread([10, 20], dim=2, ncopies=3)` to introduce a second dimension by repeating the vector as three columns. Use `transpose(a)` to exchange rows and columns and `matmul(a, b)` for a matrix product. The operator `*` between conformable arrays multiplies corresponding elements. Array operands are conformable when they have the same shape. A scalar can also broadcast across an array operand. [Matrix example](../lessons/07-matrices/matrix_operations.f90)

## Functions and subroutines

Use a function in an expression and `call` a subroutine as a statement. A `result` clause names the function's return variable. Internal and module procedures provide explicit interfaces to their callers, so the compiler knows their argument types, kinds, and ranks at the call site.

An `intent(in)` dummy argument is read-only. An `intent(out)` argument becomes undefined on entry for the scalar types in this example, so define it on each return path. Use `intent(inout)` when the caller provides a value that the procedure can update. A pure function computes a result without modifying its arguments or performing external I/O. A pure subroutine can update its explicit output and in-out arguments.

The energy example uses a pure function to compute a value and a subroutine to return the trial result and update a running total. [Energy example](../lessons/08-procedures/kinetic_energy.f90), [Fortran-lang procedures guide](https://fortran-lang.org/learn/quickstart/organising_code/)

## Modules and derived types

Put related declarations and procedures in a `module`. A standalone `private` statement makes module names private by default. A `public ::` list defines the interface that callers can import, and `use angle_math, only: ...` selects individual names from it.

A derived type groups related fields. The constructor `angle_reading(7, 90.0_real64)` creates a reading with a sample ID and an angle. Use `reading%angle_deg` to access the angle field. [Angle module](../lessons/09-modules/angle_math.f90), [derived type examples](../lessons/12-derived-types/)

## Formatted file I/O

Use `open(newunit=unit, ...)` to let the runtime choose a unit number. Use `status='old'` and `action='read'` for an existing input file or `status='new'` and `action='write'` to create an output file. Check `iostat` after opening, reading, writing, and closing. The optional `iomsg` describes I/O failures. `iostat_end` from `iso_fortran_env` marks end of file.

The CSV lesson reads each record as text and converts its fields with an internal `read`. With `advance='no'`, a read into a 129-character buffer must return `iostat_eor` for the record to fit within the 128-character limit. [File I/O lesson](../lessons/10-file-io/)

## Strings and characters

See the worked examples for fixed and deferred lengths, concatenation, substring search, comparisons, and alignment. [Strings and characters](../lessons/11-strings/)

## Dynamic memory allocation

See how to allocate storage at run time, query allocation status, resize arrays through assignment, and transfer storage with `MOVE_ALLOC`. [Dynamic memory allocation](../lessons/13-dynamic-memory/)

## Pointers

See how to associate pointers with scalars and array sections and how to manage the lifetime of those associations. [Pointers](../lessons/14-pointers/)

## Error handling

See how to check I/O and allocation status, validate input, and terminate with a chosen exit status. [Error handling](../lessons/15-error-handling/)
