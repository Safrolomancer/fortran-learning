program external_interfaces
    implicit none

    interface
        integer function explicit_double(value) result(output)
            integer, intent(in) :: value
        end function explicit_double
    end interface

    integer, external :: implicit_double

    print '(a,i0)', 'Explicit = ', explicit_double(5)
    print '(a,i0)', 'Implicit = ', implicit_double(5)
end program external_interfaces

integer function explicit_double(value) result(output)
    implicit none
    integer, intent(in) :: value
    output = 2 * value
end function explicit_double

integer function implicit_double(value) result(output)
    implicit none
    integer, intent(in) :: value
    output = 2 * value
end function implicit_double
