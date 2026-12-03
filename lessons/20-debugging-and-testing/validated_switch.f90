program validated_switch
    use, intrinsic :: iso_fortran_env, only: error_unit
    use switch_api, only: parse_switch
    implicit none
    character(:), allocatable :: token
    integer :: length, status
    logical :: active

    call get_command_argument(1, length=length, status=status)
    if (command_argument_count() /= 1 .or. status /= 0 .or. length > 16) then
        write (error_unit, '(a)') 'Supply one switch token of at most 16 characters.'
        error stop 1, quiet=.true.
    end if

    allocate(character(length) :: token)
    call get_command_argument(1, value=token, status=status)
    if (status /= 0) error stop 'Could not read the switch token.'
    call parse_switch(token, active, status)
    if (status /= 0) then
        write (error_unit, '(a)') 'Expected on or off.'
        error stop 2, quiet=.true.
    end if

    print '(a,l1)', 'Active = ', active
end program validated_switch
