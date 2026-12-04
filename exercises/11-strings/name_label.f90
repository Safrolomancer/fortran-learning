program name_label
    use iso_fortran_env, only: iostat_end, iostat_eor
    implicit none

    character(len=41) :: name
    integer :: status

    read (*, '(a)', advance='no', iostat=status) name
    if (status == iostat_end) then
        print '(a)', 'Name is required.'
    else if (status == 0) then
        error stop 'Use at most 40 characters.'
    else if (status /= iostat_eor) then
        error stop 'Could not read the name.'
    else if (len_trim(name) == 0) then
        print '(a)', 'Name is required.'
    else
        print '(a)', 'Name: ' // trim(adjustl(name))
    end if
end program name_label
