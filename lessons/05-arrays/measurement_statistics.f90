program measurement_statistics
    use iso_fortran_env, only: real64
    implicit none

    real(real64), parameter :: measurements_mv(*) = [98.0_real64, 100.0_real64, 102.0_real64]
    real(real64) :: mean_mv, sample_sd_mv
    integer :: n

    n = size(measurements_mv)
    if (n < 2) error stop 'Sample standard deviation requires at least two measurements.'

    mean_mv = sum(measurements_mv) / real(n, real64)
    sample_sd_mv = sqrt(sum((measurements_mv - mean_mv)**2) / real(n - 1, real64))

    print '(a,f6.2)', 'Minimum in mV: ', minval(measurements_mv)
    print '(a,f6.2)', 'Maximum in mV: ', maxval(measurements_mv)
    print '(a,f6.2)', 'Mean in mV: ', mean_mv
    print '(a,f6.2)', 'Sample standard deviation in mV: ', sample_sd_mv
end program measurement_statistics
