program termination_status
    use iso_fortran_env, only: error_unit
    implicit none

    character(len=8) :: mode
    integer :: status

    if (command_argument_count() /= 1) error stop 'Usage: termination_status success|failure'
    call get_command_argument(1, mode, status=status)
    if (status /= 0) error stop 'Invalid mode.'

    select case (mode)
    case ('success')
        print '(a)', 'Finished normally.'
        stop 0, quiet=.true.
    case ('failure')
        write (error_unit, '(a)') 'Stopped with an error.'
        error stop 2, quiet=.true.
    case default
        error stop 'Expected success or failure.'
    end select
end program termination_status
