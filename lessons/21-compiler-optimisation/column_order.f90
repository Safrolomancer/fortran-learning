program column_order
    implicit none
    integer :: grid(2, 3)

    grid = reshape([1, 2, 3, 4, 5, 6], shape(grid))
    print '(a,*(1x,i0))', 'First column =', grid(:, 1)
    print '(a,*(1x,i0))', 'First row =', grid(1, :)
    print '(a,*(1x,i0))', 'Element order =', reshape(grid, [size(grid)])
end program column_order
