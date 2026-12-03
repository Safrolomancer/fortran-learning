program offset_section
    implicit none
    integer :: array(5) = [1, 2, 3, 4, 5]

    call increment(array(2:4:2))
    call increment(array(1:1), 3)
    print '(a,*(1x,i0))', 'Updated =', array
contains
    pure subroutine increment(items, by)
        integer, intent(inout) :: items(:)
        integer, intent(in), optional :: by

        if (present(by)) then
            items = items + by
        else
            items = items + 1
        end if
    end subroutine increment
end program offset_section
