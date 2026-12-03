program transfer_allocation
    implicit none

    integer, allocatable :: pending(:), current(:)

    allocate(pending(3))
    pending(:) = [10, 20, 30]
    allocate(current(1), source=99)

    call move_alloc(pending, current)
    print '(a,l1)', 'Pending allocated = ', allocated(pending)
    print '(a,l1)', 'Current allocated = ', allocated(current)
    print '(a,*(1x,i0))', 'Current values =', current
end program transfer_allocation
