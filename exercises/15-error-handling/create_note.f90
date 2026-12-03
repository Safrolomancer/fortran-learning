program create_note
    implicit none

    character(len=4096) :: path
    character(len=256) :: message, write_message
    integer :: unit, status, write_status

    if (command_argument_count() /= 1) error stop 'Usage: create_note FILE'
    call get_command_argument(1, path, status=status)
    if (status /= 0 .or. len_trim(path) == 0) error stop 'Invalid path.'

    open (newunit=unit, file=path, status='new', action='write', iostat=status, iomsg=message)
    if (status /= 0) error stop 'Could not create note. ' // trim(message)

    write (unit, '(a)', iostat=write_status, iomsg=write_message) 'Fortran practice'
    close (unit, iostat=status, iomsg=message)
    if (write_status /= 0) error stop 'Could not write note. ' // trim(write_message)
    if (status /= 0) error stop 'Could not close note. ' // trim(message)

    print '(a)', 'Note created.'
end program create_note
