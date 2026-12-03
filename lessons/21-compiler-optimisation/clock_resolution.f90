program clock_resolution
    use, intrinsic :: iso_fortran_env, only: int64, real64
    implicit none
    integer(int64) :: rate
    real(real64) :: cpu_seconds

    call system_clock(count_rate=rate)
    call cpu_time(cpu_seconds)

    print '(a,l1)', 'Wall clock available = ', rate > 0
    print '(a,l1)', 'CPU timer available = ', cpu_seconds >= 0.0_real64
end program clock_resolution
