program reassignment
    implicit none

    integer, target :: first, second
    integer, pointer :: selected => null()

    first = 5
    second = 8
    selected => first
    selected = 6
    print '(a,i0)', 'First after assignment = ', first

    selected => second
    selected = 9
    print '(a,i0)', 'First after reassociation = ', first
    print '(a,i0)', 'Second after assignment = ', second
end program reassignment
