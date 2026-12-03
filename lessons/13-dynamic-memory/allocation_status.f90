program allocation_status
    implicit none

    integer, allocatable :: ticket

    print '(a,l1)', 'Initially allocated = ', allocated(ticket)
    allocate(ticket, source=42)
    print '(a,l1)', 'After ALLOCATE = ', allocated(ticket)
    print '(a,i0)', 'Ticket = ', ticket

    deallocate(ticket)
    print '(a,l1)', 'After DEALLOCATE = ', allocated(ticket)
end program allocation_status
