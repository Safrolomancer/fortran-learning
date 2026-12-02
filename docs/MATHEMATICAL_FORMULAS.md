# Operators and mathematical functions

These formulas support the examples on operators, intrinsic functions, loops, and arrays. Convert inputs to consistent units before combining quantities.

| Calculation | Formula and units |
| --- | --- |
| Circle | Area $A=\pi r^2$ in m² and circumference $C=2\pi r$ in m for radius $r\geq0$ in m |
| Length | $d_{\mathrm{km}}=d_{\mathrm m}/1000$ and $d_{\mathrm{ft}}=d_{\mathrm m}/0.3048$ for the international foot |
| Temperature | $T_{\mathrm K}=T_{\mathrm{°C}}+273.15$ and $T_{\mathrm{°F}}=\tfrac95 T_{\mathrm{°C}}+32$ |
| Angle | $\theta_{\rm rad}=\theta_{\rm deg}\pi/180$ |
| Arithmetic mean | $\bar{x}=\tfrac1n\sum_{i=1}^{n} x_i$ for $n>0$ equally weighted readings in the same units |
| Sample standard deviation | $s=\sqrt{\sum_{i=1}^{n}(x_i-\bar{x})^2/(n-1)}$ for $n\geq2$. The units are the same as the readings. |
| Integer sum | $\sum_{i=1}^n i=n(n+1)/2$ for a nonnegative integer $n$ |
| Geometric series | $\sum_{i=0}^{n-1}r^i=(1-r^n)/(1-r)$ for $r\ne1$. When $r=1$, the sum is $n$. The infinite sum is $1/(1-r)$ for $\lvert r\rvert<1$. |

A temperature difference of 1 °C equals a temperature difference of 1 K. The offset applies to the temperature itself. [NIST SI guide](https://www.nist.gov/pml/special-publication-811) · [NIST foot conversion](https://www.nist.gov/pml/us-surveyfoot/revised-unit-conversion-factors)

## Implementing the formulas

```fortran
program disk
    use iso_fortran_env, only: real64
    implicit none

    real(real64), parameter :: pi = acos(-1.0_real64)
    real(real64), parameter :: radius_m = 2.0_real64, angle_deg = 30.0_real64

    print '(a,f9.6)', 'Area in m^2: ', pi * radius_m**2
    print '(a,f9.6)', 'Sine: ', sin(angle_deg * pi / 180.0_real64)
end program disk
```

For these inputs the area is about `12.566371` m² and the sine is `0.500000`. The `**` operator is exponentiation. Fortran integer division truncates toward zero, so `9/5` evaluates to `1`. Use real operands for a real-valued ratio.

For real arguments, `sqrt(x)` requires $x\geq0$ and `log(x)` requires $x>0$. `log` is the natural logarithm, `log10` is base 10, and `exp` is the natural exponential. `sin`, `cos`, and `tan` take radian arguments. [GNU Fortran intrinsics](https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gfortran/Intrinsic-Procedures.html)

A small integer sum is a useful check of a counted loop. For larger inputs, the product `n*(n+1)` can overflow before division even when the answer fits. Choose an appropriate integer kind and check the range when adapting the example. [Summation lesson](../lessons/04-loops/summation.f90)

## Vectors

Addition, subtraction, and scalar multiplication act component by component. For vectors of equal length, the dot product is $\mathbf a\cdot\mathbf b=\sum_i a_i b_i$. The Euclidean norm is $\lVert\mathbf a\rVert_2=\sqrt{\sum_i a_i^2}$. The unit direction $\hat{\mathbf a}=\mathbf a/\lVert\mathbf a\rVert_2$ requires a nonzero vector.

For two nonzero vectors, the angle in radians is $\theta=\arccos(\hat{\mathbf a}\cdot\hat{\mathbf b})$. Clamp the computed cosine to $[-1,1]$ to account for roundoff near parallel or antiparallel directions.

The cross-product example forms the three result components with a Fortran array constructor. [Vector lessons](../lessons/06-vectors/)

## Matrices

Addition uses $C_{ij}=A_{ij}+B_{ij}$ for matrices of the same shape. For $A$ of shape $m\times k$ and $B$ of shape $k\times n$, the product has shape $m\times n$ and entries $C_{ij}=\sum_{\ell=1}^{k} A_{i\ell}B_{\ell j}$. The inner dimensions must agree.

Use `transpose` to exchange the indices and `matmul` to compute matrix products. A square identity matrix has ones on the diagonal and zeros elsewhere, so $I_m A=A I_n=A$ for an $m\times n$ matrix. [Matrix example](../lessons/07-matrices/matrix_operations.f90)
