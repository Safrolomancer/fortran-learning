program runtime_array
    implicit none

    integer, allocatable :: values(:)
    integer :: length, status, i

    length = -1
    read (*, *, iostat=status) length
    if (status /= 0) error stop 'Expected an integer length.'
    if (length < 0 .or. length > 10) error stop 'Length must be from 0 to 10.'

    allocate(values(length))
    do i = 1, size(values)
        values(i) = i
    end do
    print '(a,i0)', 'Size = ', size(values)
    print '(a,i0)', 'Sum = ', sum(values)
end program runtime_array
