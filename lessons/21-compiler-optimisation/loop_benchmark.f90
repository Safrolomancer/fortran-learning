program loop_benchmark
    use, intrinsic :: iso_fortran_env, only: int64, real64
    use loop_kernels, only: update_grid, column_pass, row_pass
    implicit none
    integer, parameter :: side = 1024, passes = 24
    real(real64), allocatable :: grid(:, :)
    integer(int64) :: rate

    call system_clock(count_rate=rate)
    if (rate <= 0) error stop 'SYSTEM_CLOCK is unavailable.'

    allocate(grid(side, side))
    call measure('Column order', column_pass)
    call measure('Row order', row_pass)
contains
    subroutine measure(label, update)
        character(*), intent(in) :: label
        procedure(update_grid) :: update
        integer :: pass
        integer(int64) :: start_tick, end_tick
        real(real64) :: start_cpu, end_cpu, wall_seconds

        grid = 0.0_real64
        call cpu_time(start_cpu)
        call system_clock(count=start_tick)
        do pass = 1, passes
            call update(grid, real(pass, real64))
        end do
        call system_clock(count=end_tick)
        call cpu_time(end_cpu)

        if (min(start_cpu, end_cpu) < 0.0_real64) error stop 'CPU_TIME is unavailable.'
        wall_seconds = real(end_tick - start_tick, real64) / real(rate, real64)
        print '(a,a,f12.6,a,f12.6)', label, ' CPU s = ', end_cpu - start_cpu, ', wall s = ', wall_seconds
        print '(a,a,i0)', label, ' checksum = ', int(sum(grid), int64)
    end subroutine measure
end program loop_benchmark
