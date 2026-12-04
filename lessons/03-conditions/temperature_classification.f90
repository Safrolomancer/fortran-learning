program temperature_classification
    use iso_fortran_env, only: real64
    use ieee_arithmetic, only: ieee_is_finite, ieee_quiet_nan, ieee_value
    implicit none

    real(real64) :: temperature_c
    integer :: status

    temperature_c = ieee_value(0.0_real64, ieee_quiet_nan)
    print '(a)', 'Enter a temperature in degrees Celsius:'
    read (*, *, iostat=status) temperature_c
    if (status /= 0) error stop 'Expected a finite temperature.'
    if (.not. ieee_is_finite(temperature_c)) error stop 'Expected a finite temperature.'
    if (temperature_c < -273.15_real64) error stop 'Temperature is below absolute zero.'

    if (temperature_c < 0.0_real64) then
        print '(a)', 'Below freezing'
    else if (temperature_c < 30.0_real64) then
        print '(a)', 'Moderate'
    else
        print '(a)', 'Hot'
    end if
end program temperature_classification
