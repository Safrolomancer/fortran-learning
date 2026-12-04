program format_sample
    use iso_fortran_env, only: real64
    implicit none

    integer, parameter :: sample_id = 12
    real(real64), parameter :: temperature_c = 21.375_real64

    print '(a,i0)', 'Sample: ', sample_id
    print '(a,f6.2,a)', 'Temperature:', temperature_c, ' deg C'
end program format_sample
