program torque
    implicit none

    integer, parameter :: displacement_m(3) = [2, 0, 0], force_n(3) = [0, 4, 0]
    integer :: moment_nm(3), reversed_nm(3)

    moment_nm = cross(displacement_m, force_n)
    reversed_nm = cross(force_n, displacement_m)
    print '(a,*(1x,i0))', 'Torque in N m:', moment_nm
    print '(a,*(1x,i0))', 'Swapped in N m:', reversed_nm

contains

    pure function cross(left, right) result(product)
        integer, intent(in) :: left(3), right(3)
        integer :: product(3)

        product = [left(2) * right(3) - left(3) * right(2), &
                   left(3) * right(1) - left(1) * right(3), &
                   left(1) * right(2) - left(2) * right(1)]
    end function cross
end program torque
