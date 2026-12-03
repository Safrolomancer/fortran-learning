program ieee_values
    use, intrinsic :: iso_fortran_env, only: real64
    use, intrinsic :: ieee_arithmetic, only: ieee_is_finite, ieee_is_nan, ieee_quiet_nan, ieee_support_nan, ieee_value
    implicit none
    real(real64) :: missing

    print '(a,l1)', 'Ordinary value finite = ', ieee_is_finite(2.0_real64)
    if (ieee_support_nan(0.0_real64)) then
        missing = ieee_value(0.0_real64, ieee_quiet_nan)
        print '(a,l1)', 'Missing value is NaN = ', ieee_is_nan(missing)
    else
        print '(a)', 'Quiet NaN unavailable for real64'
    end if
end program ieee_values
