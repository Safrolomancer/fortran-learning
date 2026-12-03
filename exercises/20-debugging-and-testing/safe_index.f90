program safe_index
    use, intrinsic :: iso_fortran_env, only: error_unit
    implicit none
    integer, parameter :: values(*) = [10, 20, 30]
    integer :: index, status

    index = 0
    read (*, *, iostat=status) index
    if (status /= 0) index = 0
    if (index < 1 .or. index > size(values)) then
        write (error_unit, '(a)') 'Expected an index from 1 to 3.'
        error stop 1, quiet=.true.
    end if
    print '(a,i0)', 'Value = ', values(index)
end program safe_index
