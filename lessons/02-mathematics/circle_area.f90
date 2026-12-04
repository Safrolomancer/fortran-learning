program circle_area
    use iso_fortran_env, only: real64
    use ieee_arithmetic, only: ieee_is_finite, ieee_quiet_nan, ieee_value
    implicit none

    real(real64), parameter :: pi = acos(-1.0_real64)
    real(real64) :: radius_m, area_m2
    integer :: status

    radius_m = ieee_value(0.0_real64, ieee_quiet_nan)
    print '(a)', 'Enter a radius in meters:'
    read (*, *, iostat=status) radius_m
    if (status /= 0) error stop 'Expected a finite radius.'
    if (.not. ieee_is_finite(radius_m)) error stop 'Expected a finite radius.'
    if (radius_m < 0.0_real64 .or. radius_m > sqrt(huge(radius_m)) / 2.0_real64) &
        error stop 'Radius is outside the supported range.'

    area_m2 = pi * radius_m**2
    print '(a,es15.7,a)', 'Area: ', area_m2, ' m^2'
end program circle_area
