program validate_count
    use iso_fortran_env, only: error_unit, iostat_eor
    implicit none

    character(len=65) :: line
    character(len=:), allocatable :: digits
    integer :: count, status

    read (*, '(a)', advance='no', iostat=status) line
    if (status == 0) call reject('Use at most 64 characters.')
    if (status /= iostat_eor) call reject('Expected a line of input.')

    digits = trim(adjustl(line))
    if (len(digits) == 0 .or. verify(digits, '0123456789') /= 0) call reject('Use decimal digits only.')
    read (digits, *, iostat=status) count
    if (status /= 0) call reject('Count is too large for an integer.')
    if (count < 1 .or. count > 20) call reject('Count must be from 1 to 20.')

    print '(a,i0)', 'Accepted count = ', count

contains

    subroutine reject(message)
        character(len=*), intent(in) :: message

        write (error_unit, '(a)') message
        error stop 1, quiet=.true.
    end subroutine reject
end program validate_count
