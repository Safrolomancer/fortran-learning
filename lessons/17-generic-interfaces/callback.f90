program callback
    implicit none

    abstract interface
        integer function transform(value) result(output)
            integer, intent(in) :: value
        end function transform
    end interface

    print '(a,i0)', 'Transformed twice = ', twice(increment, 3)
contains
    integer function twice(operation, value) result(output)
        procedure(transform) :: operation
        integer, intent(in) :: value
        output = operation(operation(value))
    end function twice

    integer function increment(value) result(output)
        integer, intent(in) :: value
        output = value + 1
    end function increment
end program callback
