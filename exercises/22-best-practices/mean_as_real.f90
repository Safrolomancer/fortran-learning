program mean_as_real
    use, intrinsic :: iso_fortran_env, only: real64
    implicit none
    real(real64) :: value
    logical :: available

    ! Convert before adding, so the intermediate sum uses real64.
    call average([huge(0), huge(0)], value, available)
    if (.not. available) error stop 'Expected a mean.'
    if (abs(value - real(huge(0), real64)) > spacing(value)) error stop 'Incorrect mean.'

    call average([integer ::], value, available)
    if (available) error stop 'Empty input has no mean.'
    print '(a)', 'Mean checks passed.'
contains
    pure subroutine average(values, mean, available)
        integer, intent(in) :: values(:)
        real(real64), intent(out) :: mean
        logical, intent(out) :: available

        mean = 0.0_real64
        available = size(values) > 0
        if (available) mean = sum(real(values, real64)) / real(size(values), real64)
    end subroutine average
end program mean_as_real
