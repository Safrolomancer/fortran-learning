program allocation_errors
    implicit none

    integer, allocatable :: values(:)
    integer :: status
    character(len=256) :: message

    allocate(values(2), source=0, stat=status, errmsg=message)
    if (status /= 0) error stop 'Initial allocation failed. ' // trim(message)
    print '(a,i0)', 'Allocated size = ', size(values)

    ! A second allocation of the same variable produces a predictable error.
    allocate(values(3), stat=status, errmsg=message)
    if (status == 0) error stop 'Expected repeated allocation to fail.'
    print '(a)', 'Repeated allocation failed. ' // trim(message)

    deallocate(values, stat=status, errmsg=message)
    if (status /= 0) error stop 'Deallocation failed. ' // trim(message)
    print '(a,l1)', 'Allocated after cleanup = ', allocated(values)
end program allocation_errors
