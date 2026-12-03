module counter_types
    implicit none
    private
    public :: counter

    type :: counter
        private
        integer :: value = 0
    contains
        procedure :: increment
        procedure :: current
    end type counter

contains

    subroutine increment(self)
        class(counter), intent(inout) :: self

        self%value = self%value + 1
    end subroutine increment

    pure integer function current(self)
        class(counter), intent(in) :: self

        current = self%value
    end function current
end module counter_types

program counter_api
    use counter_types, only: counter
    implicit none

    type(counter) :: tally

    print '(a,i0)', 'Initial = ', tally%current()
    call tally%increment()
    call tally%increment()
    print '(a,i0)', 'After two increments = ', tally%current()
end program counter_api
