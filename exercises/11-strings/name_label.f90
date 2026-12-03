program name_label
    use iso_fortran_env, only: iostat_end
    implicit none

    character(len=40) :: name
    integer :: status

    read (*, '(a)', iostat=status) name
    if (status == iostat_end) then
        print '(a)', 'Name is required.'
    else if (status /= 0) then
        error stop 'Could not read the name.'
    else if (len_trim(name) == 0) then
        print '(a)', 'Name is required.'
    else
        print '(a)', 'Name: ' // trim(adjustl(name))
    end if
end program name_label
