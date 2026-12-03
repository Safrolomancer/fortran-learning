program checked_lookup
    implicit none
    integer :: value
    logical :: found

    call get_last([4, 7], value, found)
    if (found) print '(a,i0)', 'Last value = ', value

    call get_last([integer ::], value, found)
    if (.not. found) print '(a)', 'No value available.'
contains
    pure subroutine get_last(values, value, found)
        integer, intent(in) :: values(:)
        integer, intent(out) :: value
        logical, intent(out) :: found

        value = 0
        found = size(values) > 0
        if (found) value = values(size(values))
    end subroutine get_last
end program checked_lookup
