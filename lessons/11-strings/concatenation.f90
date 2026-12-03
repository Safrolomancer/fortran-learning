program concatenation
    implicit none

    character(len=6) :: first, last

    first = 'Ada'
    last = 'Byron'
    print '(a)', 'Raw = [' // first // last // ']'
    print '(a)', 'Joined = [' // trim(first) // ' ' // trim(last) // ']'
end program concatenation
