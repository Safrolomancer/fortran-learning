program shared_target
    implicit none

    integer, target :: number
    integer, pointer :: first, second

    number = 3
    first => number
    second => first
    print '(a,l1)', 'Same target = ', associated(first, second)

    nullify(first)
    second = 4
    print '(a,l1)', 'First associated = ', associated(first)
    print '(a,i0)', 'Target after second writes = ', number
end program shared_target
