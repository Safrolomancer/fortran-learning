program array_sections
    use iso_fortran_env, only: real64
    implicit none

    real(real64), parameter :: samples_c(5) = [18.0_real64, 20.0_real64, 22.0_real64, 24.0_real64, 26.0_real64]
    real(real64), allocatable :: temperatures_k(:)

    allocate(temperatures_k(size(samples_c)))
    temperatures_k = samples_c + 273.15_real64

    print '(a,i0)', 'Count: ', size(samples_c)
    print '(a,f5.1)', 'First reading in deg C: ', samples_c(1)
    print '(a,3(1x,f4.1))', 'Section (1:5:2) in deg C:', samples_c(1:5:2)
    print '(a,f6.1)', 'Sum in deg C: ', sum(samples_c)
    print '(a,f6.2)', 'Last reading in K: ', temperatures_k(size(temperatures_k))
    deallocate(temperatures_k)
end program array_sections
