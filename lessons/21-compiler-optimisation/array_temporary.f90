program array_temporary
    implicit none
    integer :: values(6) = [1, 2, 3, 4, 5, 6]

    print '(a,l1)', 'Section contiguous = ', is_contiguous(values(1:6:2))
    call increase_packed(values(1:6:2))
    print '(a,*(1x,i0))', 'Updated =', values
contains
    subroutine increase_packed(section)
        integer, contiguous, intent(inout) :: section(:)
        section = section + 10
    end subroutine increase_packed
end program array_temporary
