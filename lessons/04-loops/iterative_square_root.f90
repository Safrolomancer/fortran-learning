program iterative_square_root
    use iso_fortran_env, only: real64
    implicit none

    integer, parameter :: max_iterations = 30
    real(real64), parameter :: target = 2.0_real64, tolerance = 1.0e-12_real64
    real(real64) :: estimate, next_estimate
    integer :: iteration

    estimate = 1.0_real64
    do iteration = 1, max_iterations
        next_estimate = 0.5_real64 * (estimate + target / estimate)
        if (abs(next_estimate - estimate) <= tolerance) exit
        estimate = next_estimate
    end do

    if (iteration > max_iterations) error stop 'Iteration limit reached.'
    print '(a,i0)', 'Iterations: ', iteration
    print '(a,f16.12)', 'Estimated square root: ', next_estimate
    print '(a,es11.3)', 'Absolute residual: ', abs(next_estimate**2 - target)
end program iterative_square_root
