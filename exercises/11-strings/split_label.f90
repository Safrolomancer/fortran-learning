program split_label
    implicit none

    character(len=40) :: label
    integer :: separator

    read (*, '(a)') label
    separator = index(label, ':')
    if (separator <= 1 .or. separator >= len_trim(label)) then
        print '(a)', 'Expected key:value.'
    else
        print '(a)', 'Key = ' // trim(label(:separator - 1))
        print '(a)', 'Value = ' // trim(label(separator + 1:))
    end if
end program split_label
