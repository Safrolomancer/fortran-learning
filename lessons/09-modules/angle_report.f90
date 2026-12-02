program angle_report
    use iso_fortran_env, only: real64
    use angle_math, only: pi, angle_reading, degrees_to_radians, radians_to_degrees
    implicit none

    type(angle_reading), parameter :: reading = angle_reading(7, 90.0_real64)

    print '(a,i0,a,f6.3,a)', 'Reading ', reading%sample_id, ': ', reading%angle_deg, ' deg'
    print '(a,f12.9)', 'Reading in rad: ', degrees_to_radians(reading%angle_deg)
    print '(a,f8.3)', 'Half-turn in deg: ', radians_to_degrees(pi)
    print '(a,f8.3)', 'Negative quarter-turn in deg: ', radians_to_degrees(-0.5_real64 * pi)
end program angle_report
