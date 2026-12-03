program regression_mean
    use, intrinsic :: iso_fortran_env, only: real64
    implicit none
    real(real64) :: result

    result = average([1, 2])
    if (abs(result - 1.5_real64) > epsilon(result)) error stop 'Expected a noninteger average.'
    print '(a,f3.1)', 'Mean = ', result
contains
    pure real(real64) function average(values) result(mean)
        integer, intent(in) :: values(:)
        mean = sum(real(values, real64)) / real(size(values), real64)
    end function average
end program regression_mean
