program read_level
    use iso_fortran_env, only: error_unit, iostat_end
    implicit none

    integer :: level, status
    character(len=256) :: message

    level = 0
    read (*, *, iostat=status, iomsg=message) level
    if (status == iostat_end) then
        write (error_unit, '(a)') 'No level was supplied.'
        stop 1, quiet=.true.
    else if (status /= 0) then
        write (error_unit, '(a)') 'Invalid integer. ' // trim(message)
        error stop 2, quiet=.true.
    else if (level < 1 .or. level > 5) then
        write (error_unit, '(a)') 'Level must be from 1 to 5.'
        error stop 3, quiet=.true.
    end if

    print '(a,i0)', 'Level = ', level
end program read_level
