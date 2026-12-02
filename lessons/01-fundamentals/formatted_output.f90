program formatted_output
    use iso_fortran_env, only: real64
    implicit none

    integer, parameter :: sample_id = 7
    real(real64), parameter :: temperature_c = 21.375_real64

    print '(a,i0)', 'Sample: ', sample_id
    print '(a,f6.2,a)', 'Temperature: ', temperature_c, ' deg C'
end program formatted_output
