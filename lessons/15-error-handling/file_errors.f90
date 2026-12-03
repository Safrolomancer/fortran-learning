program file_errors
    use iso_fortran_env, only: iostat_end
    implicit none

    character(len=4096) :: path
    character(len=80) :: line
    character(len=256) :: message, read_message
    integer :: unit, status, read_status

    if (command_argument_count() /= 1) error stop 'Usage: file_errors FILE'
    call get_command_argument(1, path, status=status)
    if (status /= 0 .or. len_trim(path) == 0) error stop 'Invalid path.'

    open (newunit=unit, file=path, status='old', action='read', iostat=status, iomsg=message)
    if (status /= 0) error stop 'Could not open input file. ' // trim(message)

    read (unit, '(a)', iostat=read_status, iomsg=read_message) line
    close (unit, iostat=status, iomsg=message)
    if (status /= 0) error stop 'Could not close input file. ' // trim(message)

    select case (read_status)
    case (0)
        print '(a)', 'First line = ' // trim(line)
    case (iostat_end)
        print '(a)', 'Input file is empty.'
    case default
        error stop 'Could not read input file. ' // trim(read_message)
    end select
end program file_errors
