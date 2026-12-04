program angle_round_trip
    use iso_fortran_env, only: real64
    use angle_math, only: angle_reading, degrees_to_radians, radians_to_degrees
    implicit none

    type(angle_reading), parameter :: sample = angle_reading(8, -45.0_real64)
    real(real64) :: radians, degrees

    radians = degrees_to_radians(sample%angle_deg)
    degrees = radians_to_degrees(radians)
    if (abs(degrees - sample%angle_deg) > 1.0e-12_real64) error stop 'Angle round-trip failed.'
    print '(a,f13.10)', 'Radians: ', radians
    print '(a,f6.1)', 'Degrees: ', degrees
end program angle_round_trip
