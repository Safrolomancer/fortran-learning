program floating_exception
    use, intrinsic :: iso_fortran_env, only: real64
    implicit none
    real(real64) :: denominator
    integer :: status

    read (*, *, iostat=status) denominator
    if (status /= 0) error stop 'Expected a real denominator.'
    print '(f6.2)', 1.0_real64 / denominator
end program floating_exception
