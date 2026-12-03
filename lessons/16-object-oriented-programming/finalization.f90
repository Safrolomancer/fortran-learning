module session_types
    implicit none

    type :: session
        integer :: number
    contains
        final :: finish_session
    end type session
contains
    subroutine finish_session(item)
        type(session), intent(inout) :: item
        print '(a,i0)', 'Finalizing session ', item%number
    end subroutine finish_session
end module session_types

program finalization
    use session_types, only: session
    implicit none

    block
        type(session) :: current
        current%number = 7
        print '(a)', 'Session in use'
    end block
    print '(a)', 'After block'
end program finalization
