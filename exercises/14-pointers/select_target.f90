program select_target
    implicit none

    integer, target :: first, second
    integer, pointer :: selected => null()
    integer :: choice, status

    first = 11
    second = 22
    choice = 0
    read (*, *, iostat=status) choice
    if (status /= 0) error stop 'Expected a selection.'

    select case (choice)
    case (1)
        selected => first
    case (2)
        selected => second
    end select

    if (associated(selected)) then
        print '(a,i0)', 'Selected = ', selected
    else
        print '(a)', 'No target selected.'
    end if
end program select_target
