program edit_slice
    implicit none

    integer, target :: values(4)
    integer, pointer :: tail(:)

    values = [1, 2, 3, 4]
    tail => values(3:)
    tail = [30, 40]

    print '(a,*(1x,i0))', 'Tail =', tail
    print '(a,*(1x,i0))', 'Values =', values
end program edit_slice
