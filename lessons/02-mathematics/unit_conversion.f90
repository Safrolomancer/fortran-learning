program unit_conversion
    use iso_fortran_env, only: real64
    implicit none

    real(real64) :: meters
    real(real64) :: kilometers
    real(real64) :: feet
    real(real64) :: celsius
    real(real64) :: kelvin
    real(real64) :: fahrenheit

    print *, "Enter distance in meters:"
    read *, meters

    kilometers = meters / 1000.0_real64
    feet = meters / 0.3048_real64

    print *, "Kilometers:", kilometers
    print *, "Feet:", feet

    print *, "Enter temperature in Celsius:"
    read *, celsius

    kelvin = celsius + 273.15_real64
    fahrenheit = celsius * 9.0_real64 / 5.0_real64 &
                 + 32.0_real64

    print *, "Kelvin:", kelvin
    print *, "Fahrenheit:", fahrenheit

end program unit_conversion
