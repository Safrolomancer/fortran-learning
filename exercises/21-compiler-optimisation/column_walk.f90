program column_walk
    implicit none
    integer :: cells(2, 3), row, column

    do column = 1, size(cells, 2)
        do row = 1, size(cells, 1)
            cells(row, column) = row + 10 * column
        end do
    end do

    print '(a,*(1x,i0))', 'In memory order =', reshape(cells, [size(cells)])
end program column_walk
