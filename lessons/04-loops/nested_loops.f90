program nested_loops
    implicit none

    integer :: row, column

    print '(a)', 'Multiplication table (3 rows, 4 columns)'
    do row = 1, 3
        do column = 1, 4
            write (*, '(i4)', advance='no') row * column
        end do
        write (*, '()')
    end do
end program nested_loops
