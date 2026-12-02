program precision_example
    use iso_fortran_env, only: real32, real64
    implicit none

    real(real32) :: single_value
    real(real64) :: double_value

    single_value = 1.0_real32 / 3.0_real32
    double_value = 1.0_real64 / 3.0_real64

    print *, "Single precision:", single_value
    print *, "Double precision:", double_value

    print *, "Single precision epsilon:", epsilon(single_value)
    print *, "Double precision epsilon:", epsilon(double_value)

end program precision_example