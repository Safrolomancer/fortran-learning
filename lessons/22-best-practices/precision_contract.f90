program precision_contract
    use, intrinsic :: iso_fortran_env, only: real64
    implicit none

    real(real64), parameter :: tenth = 0.1_real64
    real(real64), parameter :: tolerance = 8.0_real64 * epsilon(tenth)
    real(real64) :: total

    total = sum([tenth, tenth, tenth])
    print '(a,l1)', 'Within tolerance = ', abs(total - 0.3_real64) <= tolerance
end program precision_contract
