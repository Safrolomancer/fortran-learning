program procedure_selection
    implicit none
    abstract interface
        integer function change_value(value) result(output)
            integer, intent(in) :: value
        end function change_value
    end interface

    procedure(change_value), pointer :: operation => null()

    print '(a,l1)', 'Initially associated = ', associated(operation)
    operation => increment
    print '(a,i0)', 'Increment = ', operation(4)
    operation => double_value
    print '(a,i0)', 'Double = ', operation(4)
contains
    integer function increment(value) result(output)
        integer, intent(in) :: value
        output = value + 1
    end function increment

    integer function double_value(value) result(output)
        integer, intent(in) :: value
        output = 2 * value
    end function double_value

end program procedure_selection
