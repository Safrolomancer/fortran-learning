program measurement_validation
    use iso_fortran_env, only: real64
    use ieee_arithmetic, only: ieee_is_finite, ieee_quiet_nan, ieee_value
    implicit none

    real(real64), parameter :: minimum_kpa = 80.0_real64, maximum_kpa = 120.0_real64
    real(real64) :: pressure_kpa
    integer :: status

    pressure_kpa = ieee_value(0.0_real64, ieee_quiet_nan)
    print '(a)', 'Enter a pressure reading in kPa:'
    read (*, *, iostat=status) pressure_kpa
    if (status /= 0) then
        print '(a)', 'Invalid reading'
    else if (.not. ieee_is_finite(pressure_kpa)) then
        print '(a)', 'Invalid reading'
    else if (pressure_kpa < minimum_kpa .or. pressure_kpa > maximum_kpa) then
        print '(a)', 'Outside the example range'
    else
        print '(a)', 'Within the example range'
    end if
end program measurement_validation
