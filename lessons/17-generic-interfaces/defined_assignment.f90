module flag_operations
    implicit none

    type :: flag
        logical :: enabled
    end type flag

    interface assignment(=)
        module procedure assign_flag
    end interface
contains
    subroutine assign_flag(left, right)
        type(flag), intent(out) :: left
        integer, intent(in) :: right
        left%enabled = right /= 0
    end subroutine assign_flag
end module flag_operations

program defined_assignment
    use flag_operations, only: flag, assignment(=)
    implicit none
    type(flag) :: active

    active = 1
    print '(a,l1)', 'One = ', active%enabled
    active = 0
    print '(a,l1)', 'Zero = ', active%enabled
end program defined_assignment
