program resize_list
    implicit none

    integer, allocatable :: values(:), expanded(:)
    integer :: old_size

    allocate(values(2))
    values(:) = [4, 7]
    old_size = size(values)
    allocate(expanded(old_size + 1))
    expanded(:old_size) = values
    expanded(old_size + 1) = 9

    call move_alloc(expanded, values)
    print '(a,*(1x,i0))', 'Values =', values
    print '(a,l1)', 'Expanded allocated = ', allocated(expanded)
end program resize_list
