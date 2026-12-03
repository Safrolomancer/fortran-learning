program elemental_transform
    implicit none

    print '(a,i0)', 'Scalar = ', square(3)
    print '(a,*(1x,i0))', 'Array =', square([1, 2, 3])
    print '(a,i0)', 'Recursive sum = ', sum_to(5)
contains
    pure elemental integer function square(value) result(output)
        integer, intent(in) :: value
        output = value * value
    end function square
    recursive integer function sum_to(value) result(total)
        integer, intent(in) :: value

        if (value <= 0) then
            total = 0
        else
            total = value + sum_to(value - 1)
        end if
    end function sum_to
end program elemental_transform
