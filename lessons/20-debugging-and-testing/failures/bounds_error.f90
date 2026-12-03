program bounds_error
    implicit none
    integer, parameter :: values(*) = [10, 20, 30]
    integer :: index, status

    read (*, *, iostat=status) index
    if (status /= 0) error stop 'Expected an integer index.'
    print '(i0)', values(index)
end program bounds_error
