program align_word
    implicit none

    character(len=8) :: word
    integer :: status

    read (*, '(a)', iostat=status) word
    if (status /= 0) error stop 'Expected a word line.'
    print '(a)', 'Left = [' // adjustl(word) // ']'
    print '(a)', 'Right = [' // adjustr(word) // ']'
    print '(a,i0)', 'Word length = ', len_trim(adjustl(word))
end program align_word
