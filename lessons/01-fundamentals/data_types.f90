program data_types
    implicit none

    integer :: quantity = 5
    real :: temperature = 20.5
    double precision :: pi = 3.141592653589793d0
    logical :: system_ready = .true.
    character(len=20) :: language = "Fortran"
    complex :: z = (3.0, 4.0)

    print *, "Integer:", quantity
    print *, "Real:", temperature
    print *, "Double precision:", pi
    print *, "Logical:", system_ready
    print *, "Character:", trim(language)
    print *, "Complex:", z
    print *, "Real and imaginary parts:", real(z), aimag(z)
    print *, "Magnitude:", abs(z)
end program data_types
