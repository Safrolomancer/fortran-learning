program input_output
    implicit none

    character(len=50) :: name
    real :: temperature

    print *, "Enter your name:"
    read (*, '(A)') name

    print *, "Enter temperature in Celsius:"
    read *, temperature

    print *, "Welcome, ", trim(name)
    print *, "Temperature:", temperature, "C"

end program input_output