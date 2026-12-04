program unit_conversion
    use iso_fortran_env, only: real64
    use ieee_arithmetic, only: ieee_is_finite, ieee_quiet_nan, ieee_value
    implicit none

    real(real64) :: meters
    real(real64) :: kilometers
    real(real64) :: feet
    real(real64) :: celsius
    real(real64) :: kelvin
    real(real64) :: fahrenheit
    integer :: status

    print *, "Enter distance in meters:"
    meters = ieee_value(0.0_real64, ieee_quiet_nan)
    read (*, *, iostat=status) meters
    if (status /= 0) error stop 'Expected a finite distance.'
    if (.not. ieee_is_finite(meters)) error stop 'Expected a finite distance.'

    kilometers = meters / 1000.0_real64
    feet = meters / 0.3048_real64
    if (.not. ieee_is_finite(feet)) error stop 'Distance conversion exceeds the finite range.'

    print *, "Kilometers:", kilometers
    print *, "Feet:", feet

    print *, "Enter temperature in Celsius:"
    celsius = ieee_value(0.0_real64, ieee_quiet_nan)
    read (*, *, iostat=status) celsius
    if (status /= 0) error stop 'Expected a finite temperature.'
    if (.not. ieee_is_finite(celsius)) error stop 'Expected a finite temperature.'

    kelvin = celsius + 273.15_real64
    fahrenheit = celsius * (9.0_real64 / 5.0_real64) + 32.0_real64
    if (.not. ieee_is_finite(fahrenheit)) error stop 'Temperature conversion exceeds the finite range.'

    print *, "Kelvin:", kelvin
    print *, "Fahrenheit:", fahrenheit
end program unit_conversion
