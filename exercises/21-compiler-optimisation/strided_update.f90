program strided_update
    implicit none
    integer :: values(6) = [1, 2, 3, 4, 5, 6]

    call double_values(values(2:6:2))
    print '(a,*(1x,i0))', 'Values =', values
contains
    subroutine double_values(section)
        integer, intent(inout) :: section(:)
        print '(a,l1)', 'Dummy contiguous = ', is_contiguous(section)
        section = 2 * section
    end subroutine double_values
end program strided_update
