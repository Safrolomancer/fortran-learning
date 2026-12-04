program temperature_records
    use iso_fortran_env, only: real64
    implicit none

    integer, parameter :: readings_c(*) = [18, 19, 20, 21, 22, 23]
    integer :: selected_c(3)
    real(real64), allocatable :: selected_k(:)

    selected_c = readings_c(2::2)
    allocate(selected_k(size(selected_c)))
    selected_k(:) = real(selected_c, real64) + 273.15_real64

    print '(a,i0,a,i0)', 'First and last in deg C: ', readings_c(1), ' ', readings_c(size(readings_c))
    print '(a,*(1x,i0))', 'Selected in deg C:', selected_c
    print '(a,i0)', 'Sum in deg C: ', sum(selected_c)
    print '(a,*(1x,f6.2))', 'Selected in K:', selected_k
end program temperature_records
