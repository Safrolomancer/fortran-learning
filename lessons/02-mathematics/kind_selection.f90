program kind_selection
    use iso_fortran_env, only: int32, int64
    implicit none

    ! These requirements must be supported by the target compiler.
    integer, parameter :: long_count = selected_int_kind(12)
    integer, parameter :: measured_real = selected_real_kind(p=12, r=100)
    integer(long_count), parameter :: count = 123456789012_long_count
    real(measured_real), parameter :: reading = 1.0_measured_real / 7.0_measured_real

    print '(a,i0)', 'Count = ', count
    print '(a,l1)', 'Integer range at least 12 = ', range(count) >= 12
    print '(a,l1)', 'Real precision at least 12 = ', precision(reading) >= 12
    print '(a,l1)', 'Real range at least 100 = ', range(reading) >= 100
    print '(a,i0)', 'INT32 storage bits = ', storage_size(0_int32)
    print '(a,i0)', 'INT64 storage bits = ', storage_size(0_int64)
end program kind_selection
