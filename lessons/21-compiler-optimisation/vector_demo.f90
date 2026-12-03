program vector_demo
    use, intrinsic :: iso_fortran_env, only: real64
    use vector_kernel, only: add_one
    implicit none
    real(real64) :: values(3) = [1.0_real64, 2.0_real64, 3.0_real64]

    call add_one(values)
    print '(a,*(1x,f3.1))', 'Values =', values
end program vector_demo
