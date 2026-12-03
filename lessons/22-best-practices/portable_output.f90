program portable_output
    use, intrinsic :: iso_fortran_env, only: error_unit, output_unit
    implicit none
    integer :: status

    write (output_unit, '(a)', iostat=status) 'Message written to standard output.'
    if (status /= 0) then
        write (error_unit, '(a)') 'Could not write the message.'
        error stop 1, quiet=.true.
    end if
end program portable_output
