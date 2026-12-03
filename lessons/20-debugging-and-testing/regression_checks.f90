program regression_checks
    use switch_api, only: parse_switch
    implicit none
    logical :: active
    integer :: status

    call parse_switch('', active, status)
    if (status /= 1 .or. active) error stop 'Empty input must be rejected.'
    call parse_switch('onward', active, status)
    if (status /= 1 .or. active) error stop 'A valid prefix must not be accepted as a full token.'

    print '(a)', 'Empty and partial tokens rejected.'
end program regression_checks
