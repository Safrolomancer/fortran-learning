program runtime_table
    implicit none

    integer, allocatable :: table(:, :)
    integer :: rows, columns, status

    rows = -1
    columns = -1
    read (*, *, iostat=status) rows, columns
    if (status /= 0) error stop 'Expected two integer extents.'
    if (rows < 0 .or. rows > 10 .or. columns < 0 .or. columns > 10) error stop 'Use extents from 0 to 10.'

    allocate(table(rows, columns), source=1)
    print '(a,i0,a,i0)', 'Shape = ', size(table, 1), ' x ', size(table, 2)
    print '(a,i0)', 'Element count = ', size(table)
    print '(a,i0)', 'Sum = ', sum(table)
end program runtime_table
