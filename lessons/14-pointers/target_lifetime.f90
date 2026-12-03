program target_lifetime
    implicit none

    integer, target, allocatable :: values(:)
    integer, pointer :: view(:)

    allocate(values(2), source=5)
    view => values
    print '(a,i0)', 'Sum through view = ', sum(view)

    nullify(view)
    deallocate(values)
    print '(a,l1)', 'View associated = ', associated(view)
    print '(a,l1)', 'Target allocated = ', allocated(values)
end program target_lifetime
