module step_operations
    implicit none
    private
    public :: next_value

    interface next_value
        module procedure next_integer, next_real
    end interface next_value
contains
    integer function next_integer(value) result(next)
        integer, intent(in) :: value
        next = value + 1
    end function next_integer

    real function next_real(value) result(next)
        real, intent(in) :: value
        next = value + 0.5
    end function next_real
end module step_operations

program overloaded_name
    use step_operations, only: next_value
    implicit none

    print '(a,i0)', 'Integer = ', next_value(4)
    print '(a,f3.1)', 'Real = ', next_value(4.0)
end program overloaded_name
