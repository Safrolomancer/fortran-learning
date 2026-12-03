program owned_buffer
    implicit none
    integer, allocatable :: chosen(:)

    chosen = choose_even([1, 2, 3, 4])
    print '(a,*(1x,i0))', 'Selected =', chosen

    chosen = choose_even([1, 3, 5])
    print '(a,i0)', 'Empty result size = ', size(chosen)
contains
    pure function choose_even(values) result(selected)
        integer, intent(in) :: values(:)
        integer, allocatable :: selected(:)

        selected = pack(values, mod(values, 2) == 0)
    end function choose_even
end program owned_buffer
