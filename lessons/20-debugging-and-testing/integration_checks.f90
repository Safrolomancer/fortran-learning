program integration_checks
    use switch_api, only: parse_switch
    implicit none
    integer :: record, status
    character(8) :: token
    logical :: active

    open (newunit=record, status='scratch', action='readwrite', iostat=status)
    if (status /= 0) error stop 'Could not open scratch file.'
    write (record, '(a)', iostat=status) 'on'
    if (status /= 0) error stop 'Could not write fixture.'
    rewind (record, iostat=status)
    if (status /= 0) error stop 'Could not rewind fixture.'

    read (record, '(a)', iostat=status) token
    if (status /= 0) error stop 'Could not read fixture.'
    call parse_switch(token, active, status)
    if (.not. active .or. status /= 0) error stop 'File token should enable the switch.'

    close (record, iostat=status)
    if (status /= 0) error stop 'Could not close the scratch file.'
    print '(a)', 'File and parser work together.'
end program integration_checks
