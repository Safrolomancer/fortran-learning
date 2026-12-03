program unit_checks
    use switch_api, only: parse_switch
    implicit none
    logical :: active
    integer :: status

    call parse_switch('on', active, status)
    call require(active .and. status == 0, 'on should enable the switch')

    call parse_switch('off', active, status)
    call require(.not. active .and. status == 0, 'off should disable the switch')

    call parse_switch('maybe', active, status)
    call require(.not. active .and. status == 1, 'unknown tokens should fail')
    print '(a)', 'Switch unit checks passed.'
contains
    subroutine require(condition, message)
        logical, intent(in) :: condition
        character(*), intent(in) :: message

        if (.not. condition) error stop message
    end subroutine require
end program unit_checks
