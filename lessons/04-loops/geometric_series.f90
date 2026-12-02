program geometric_series
    use iso_fortran_env, only: real64
    implicit none

    integer, parameter :: term_count = 8
    real(real64), parameter :: ratio = 0.5_real64
    real(real64) :: partial_sum, term
    integer :: i

    partial_sum = 0.0_real64
    term = 1.0_real64
    do i = 1, term_count
        partial_sum = partial_sum + term
        term = ratio * term
    end do

    print '(a,f12.9)', 'Partial sum: ', partial_sum
    print '(a,f12.9)', 'Infinite sum: ', 1.0_real64 / (1.0_real64 - ratio)
end program geometric_series
