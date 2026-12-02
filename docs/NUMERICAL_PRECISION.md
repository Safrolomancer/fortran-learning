# Numerical precision

`real32` and `real64` from `iso_fortran_env` identify real kinds with 32-bit and 64-bit storage when available. On the repository's GNU Fortran setup they use IEEE binary32 and binary64. `precision(x)` estimates decimal precision and `epsilon(x)` gives the spacing from 1 to the next larger representable number for that kind. Spacing varies with magnitude. [GNU Fortran intrinsic kinds](https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gfortran/ISO_005fFORTRAN_005fENV.html)

| IEEE format | Decimal precision reported by `precision` | Spacing at 1 |
| --- | ---: | ---: |
| binary32 | 6 | $1.1920929\times10^{-7}$ |
| binary64 | 15 | $2.2204460\times10^{-16}$ |

## Literal kinds and roundoff

Most decimal fractions, including 0.1, have no finite binary representation. Specify the kind on a literal used in a real64 calculation. Assigning a default-kind expression to a real64 variable can only widen the value already computed.

```fortran
program compare_kinds
    use iso_fortran_env, only: real32, real64
    implicit none

    real(real64) :: widened, direct, difference

    widened = real(1.0_real32 / 3.0_real32, real64)
    direct = 1.0_real64 / 3.0_real64
    difference = abs(direct - widened)

    print '(a,es24.16)', 'Widened single-precision result: ', widened
    print '(a,es24.16)', 'Direct double-precision result: ', direct
    print '(a,es24.16)', 'Absolute difference: ', difference
end program compare_kinds
```

The example shows a difference of about $9.93\times10^{-9}$. Repeated arithmetic can accumulate rounding error, and subtracting nearby numbers can magnify the relative effect of earlier rounding. [Precision lesson](../lessons/02-mathematics/precision.f90)

## Comparing computed values

Choose an absolute tolerance in the same units as the result and a dimensionless relative tolerance appropriate to its scale. A useful symmetric check is

$$
\lvert a-b\rvert\leq \max\big(\mathrm{atol}, \mathrm{rtol}\max(\lvert a\rvert,\lvert b\rvert)\big).
$$

The absolute term handles values near zero. The relative term scales the comparison for larger values. The angles exercise uses an absolute tolerance when checking a conversion from degrees to radians and back. [Angle conversion exercise](../exercises/09-modules/)
