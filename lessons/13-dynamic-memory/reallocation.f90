program reallocation
    implicit none

    integer, allocatable :: values(:)

    allocate(values(2))
    values(:) = [2, 4]
    print '(a,i0)', 'Original size = ', size(values)

    values = [2, 4, 6]
    print '(a,i0)', 'New size = ', size(values)
    print '(a,*(1x,i0))', 'Values =', values
end program reallocation
