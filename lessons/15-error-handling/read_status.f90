program read_status
    use iso_fortran_env, only: error_unit, iostat_end
    implicit none

    integer :: number, status
    character(len=256) :: message

    read (*, '(i8)', iostat=status, iomsg=message) number
    select case (status)
    case (0)
        print '(a,i0)', 'Integer = ', number
    case (iostat_end)
        print '(a)', 'Reached end of input.'
    case default
        write (error_unit, '(a)') 'Could not read integer. ' // trim(message)
        error stop 1, quiet=.true.
    end select
end program read_status
