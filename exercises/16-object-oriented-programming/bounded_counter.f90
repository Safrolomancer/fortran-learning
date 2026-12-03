module bounded_counters
    implicit none
    private
    public :: counter

    type :: counter
        integer, private :: value = 0
    contains
        procedure :: advance
        procedure :: current
    end type counter
contains
    subroutine advance(self)
        class(counter), intent(inout) :: self
        if (self%value < 2) self%value = self%value + 1
    end subroutine advance

    integer function current(self) result(value)
        class(counter), intent(in) :: self
        value = self%value
    end function current
end module bounded_counters

program bounded_counter
    use bounded_counters, only: counter
    implicit none
    type(counter) :: steps
    integer :: index

    do index = 1, 3
        call steps%advance()
    end do
    print '(a,i0)', 'Count = ', steps%current()
end program bounded_counter
