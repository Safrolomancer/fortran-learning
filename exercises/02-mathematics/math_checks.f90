program math_checks
    use iso_fortran_env, only: real64
    implicit none

    real(real64), parameter :: pi = acos(-1.0_real64), tolerance = 1.0e-6_real64
    real(real64) :: radians, sine, cosine, root, logarithm

    radians = 30.0_real64 * pi / 180.0_real64
    sine = sin(radians)
    cosine = cos(radians)
    root = sqrt(81.0_real64)
    logarithm = log(exp(2.0_real64))
    if (abs(sine - 0.5_real64) > tolerance .or. abs(cosine - 0.8660254_real64) > tolerance) &
        error stop 'Trigonometric result outside tolerance.'
    if (abs(root - 9.0_real64) > tolerance .or. abs(logarithm - 2.0_real64) > tolerance) &
        error stop 'Square root or logarithm outside tolerance.'

    print '(a,f9.7)', 'Sine: ', sine
    print '(a,f9.7)', 'Cosine: ', cosine
    print '(a,f3.1)', 'Square root: ', root
    print '(a,f3.1)', 'Logarithm: ', logarithm
end program math_checks
