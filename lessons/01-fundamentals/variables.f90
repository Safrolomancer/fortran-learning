program variables
    implicit none

    integer :: number
    real :: temperature
    character(len=30) :: topic

    real, parameter :: pi = 3.14159265

    number = 10
    temperature = 25.5
    topic = "Fortran fundamentals"

    print *, "Number:", number
    print *, "Temperature:", temperature
    print *, "Topic:", trim(topic)
    print *, "PI:", pi

end program variables
