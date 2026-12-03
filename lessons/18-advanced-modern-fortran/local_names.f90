program local_names
    implicit none
    integer :: values(3) = [2, 4, 6]

    block
        integer :: increment
        increment = 3

        associate (tail => values(2:))
            tail = tail + increment
        end associate
    end block
    print '(a,*(1x,i0))', 'Values =', values
end program local_names
