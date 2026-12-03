program align_word
    implicit none

    character(len=8) :: word

    read (*, '(a)') word
    print '(a)', 'Left = [' // adjustl(word) // ']'
    print '(a)', 'Right = [' // adjustr(word) // ']'
    print '(a,i0)', 'Word length = ', len_trim(adjustl(word))
end program align_word
