program release_buffer
    implicit none

    integer, allocatable :: buffer(:)
    integer :: status
    character(len=256) :: message

    deallocate(buffer, stat=status, errmsg=message)
    if (status == 0) error stop 'Expected deallocation to fail.'
    print '(a)', 'Deallocation failed. ' // trim(message)

    allocate(buffer(1), source=0, stat=status, errmsg=message)
    if (status /= 0) error stop 'Could not allocate buffer. ' // trim(message)
    if (allocated(buffer)) then
        deallocate(buffer, stat=status, errmsg=message)
        if (status /= 0) error stop 'Could not release buffer. ' // trim(message)
    end if
    print '(a,l1)', 'Buffer allocated = ', allocated(buffer)
end program release_buffer
