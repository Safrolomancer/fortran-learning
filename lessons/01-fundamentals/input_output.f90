program input_output
    use iso_fortran_env, only: iostat_eor
    use ieee_arithmetic, only: ieee_is_finite, ieee_quiet_nan, ieee_value
    implicit none

    character(len=51) :: name
    real :: temperature
    integer :: status

    print *, "Enter your name:"
    read (*, '(a)', advance='no', iostat=status) name
    if (status == 0) error stop 'Use at most 50 characters for the name.'
    if (status /= iostat_eor) error stop 'Expected a name.'
    if (len_trim(name) == 0) error stop 'Expected a name.'

    print *, "Enter temperature in Celsius:"
    ! A list-directed read can leave the variable untouched, for example on '/'.
    temperature = ieee_value(0.0, ieee_quiet_nan)
    read (*, *, iostat=status) temperature
    if (status /= 0) error stop 'Expected a finite temperature.'
    if (.not. ieee_is_finite(temperature)) error stop 'Expected a finite temperature.'

    print *, "Welcome, ", trim(name)
    print *, "Temperature:", temperature, "C"
end program input_output
