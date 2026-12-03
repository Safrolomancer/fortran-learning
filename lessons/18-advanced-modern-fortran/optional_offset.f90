program optional_offset
    implicit none
    integer :: values(4) = [1, 2, 3, 4]

    print '(a,i0)', 'Default total = ', total(values(1:4:2))
    print '(a,i0)', 'Adjusted total = ', total(values(1:4:2), offset=5)
contains
    pure integer function total(values, offset) result(output)
        integer, intent(in) :: values(:)
        integer, intent(in), optional :: offset

        output = sum(values)
        if (present(offset)) output = output + offset
    end function total
end program optional_offset
