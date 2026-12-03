program elemental_offset
    implicit none

    interface offset
        procedure :: offset_integer, offset_real
    end interface offset

    print '(a,*(1x,i0))', 'Integers =', offset([1, 2, 3])
    print '(a,*(1x,f3.1))', 'Reals =', offset([1.0, 2.0])
contains
    elemental integer function offset_integer(value) result(output)
        integer, intent(in) :: value
        output = value + 2
    end function offset_integer

    elemental real function offset_real(value) result(output)
        real, intent(in) :: value
        output = value + 0.5
    end function offset_real
end program elemental_offset
