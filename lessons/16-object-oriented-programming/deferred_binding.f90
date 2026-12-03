module rule_types
    implicit none

    type, abstract :: rule
    contains
        procedure(apply_rule), deferred :: apply
    end type rule

    abstract interface
        integer function apply_rule(self, value) result(output)
            import :: rule
            class(rule), intent(in) :: self
            integer, intent(in) :: value
        end function apply_rule
    end interface

    type, extends(rule) :: offset_rule
        integer :: amount
    contains
        procedure :: apply => add_offset
    end type offset_rule
contains
    integer function add_offset(self, value) result(output)
        class(offset_rule), intent(in) :: self
        integer, intent(in) :: value
        output = value + self%amount
    end function add_offset
end module rule_types

program deferred_binding
    use rule_types, only: offset_rule, rule
    implicit none
    class(rule), allocatable :: active_rule

    allocate(active_rule, source=offset_rule(3))
    print '(a,i0)', 'Result = ', active_rule%apply(10)
end program deferred_binding
