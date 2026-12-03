program comparison
    implicit none

    character(len=6) :: word

    word = '  Ada'
    print '(a)', 'Left = [' // adjustl(word) // ']'
    print '(a)', 'Right = [' // adjustr(word) // ']'
    print '(a,l1)', 'Equal after shifting = ', adjustl(word) == 'Ada'
    print '(a,l1)', 'Same case = ', adjustl(word) == 'ada'
    print '(a,l1)', 'Ada precedes Bea in ASCII = ', llt('Ada', 'Bea')
end program comparison
