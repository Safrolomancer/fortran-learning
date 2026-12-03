module switch_api
    implicit none
    private
    public :: parse_switch

contains
    pure subroutine parse_switch(token, active, status)
        character(*), intent(in) :: token
        logical, intent(out) :: active
        integer, intent(out) :: status

        status = 0
        select case (token)
        case ('on')
            active = .true.
        case ('off')
            active = .false.
        case default
            active = .false.
            status = 1
        end select
    end subroutine parse_switch
end module switch_api
