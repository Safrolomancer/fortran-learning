program vector_geometry
    use iso_fortran_env, only: real64
    implicit none

    real(real64), parameter :: lever_m(3) = [3.0_real64, 4.0_real64, 0.0_real64]
    real(real64), parameter :: force_n(3) = [0.0_real64, 5.0_real64, 0.0_real64]
    real(real64), parameter :: pi = acos(-1.0_real64)
    real(real64) :: lever_length_m, force_size_n, lever_direction(3), torque_nm(3), cosine

    lever_length_m = norm2(lever_m)
    force_size_n = norm2(force_n)
    if (lever_length_m <= 0.0_real64 .or. force_size_n <= 0.0_real64) &
        error stop 'Directions and angles require nonzero vectors.'

    lever_direction = lever_m / lever_length_m
    cosine = dot_product(lever_direction, force_n / force_size_n)
    cosine = max(-1.0_real64, min(1.0_real64, cosine))
    torque_nm = [lever_m(2)*force_n(3) - lever_m(3)*force_n(2), &
                 lever_m(3)*force_n(1) - lever_m(1)*force_n(3), &
                 lever_m(1)*force_n(2) - lever_m(2)*force_n(1)]

    print '(a,3(1x,f6.2))', 'Lever plus itself in m:', lever_m + lever_m
    print '(a,3(1x,f6.2))', 'Lever minus [1, 0, 0] in m:', lever_m - [1.0_real64, 0.0_real64, 0.0_real64]
    print '(a,3(1x,f6.2))', 'Half lever in m:', 0.5_real64 * lever_m
    print '(a,f6.2)', 'Lever length in m: ', lever_length_m
    print '(a,3(1x,f6.2))', 'Lever direction:', lever_direction
    print '(a,f8.4)', 'Angle in deg: ', acos(cosine) * 180.0_real64 / pi
    print '(a,3(1x,f6.2))', 'Torque in N m:', torque_nm
end program vector_geometry
