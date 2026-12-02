program math_functions
    implicit none

    real, parameter :: pi = acos(-1.0)
    real :: angle = 45.0
    real :: radians

    radians = angle * pi / 180.0

    print *, "Square root:", sqrt(25.0)
    print *, "Absolute value:", abs(-15.0)
    print *, "Sine:", sin(radians)
    print *, "Cosine:", cos(radians)
    print *, "Tangent:", tan(radians)
    print *, "Natural logarithm:", log(10.0)
    print *, "Base-10 logarithm:", log10(100.0)
    print *, "Exponential:", exp(2.0)
    print *, "Maximum:", max(10, 20)
    print *, "Minimum:", min(10, 20)

end program math_functions