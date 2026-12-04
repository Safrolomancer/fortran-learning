program split_label
    use iso_fortran_env, only: iostat_end, iostat_eor
    implicit none

    character(len=41) :: label
    integer :: separator, status

    read (*, '(a)', advance='no', iostat=status) label
    if (status == iostat_end) then
        print '(a)', 'Expected key:value.'
        stop
    end if
    if (status == 0) error stop 'Use at most 40 characters.'
    if (status /= iostat_eor) error stop 'Could not read the label.'

    separator = index(label, ':')
    if (separator <= 1 .or. separator >= len_trim(label)) then
        print '(a)', 'Expected key:value.'
    else if (len_trim(label(:separator - 1)) == 0) then
        print '(a)', 'Expected key:value.'
    else
        print '(a)', 'Key = ' // trim(label(:separator - 1))
        print '(a)', 'Value = ' // trim(label(separator + 1:))
    end if
end program split_label
