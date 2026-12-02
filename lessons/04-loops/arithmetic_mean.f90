program arithmetic_mean
    use iso_fortran_env, only: real64
    implicit none

    real(real64), parameter :: samples_c(*) = [4.0_real64, 6.0_real64, 11.0_real64]
    real(real64) :: total_c
    integer :: i

    total_c = 0.0_real64
    do i = 1, size(samples_c)
        total_c = total_c + samples_c(i)
    end do

    print '(a,f5.2,a)', 'Mean: ', total_c / real(size(samples_c), real64), ' deg C'
end program arithmetic_mean
