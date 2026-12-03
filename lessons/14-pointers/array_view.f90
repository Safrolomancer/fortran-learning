program array_view
    implicit none

    integer, target :: values(5)
    integer, pointer :: alternate(:)

    values = [10, 20, 30, 40, 50]
    alternate => values(2:4:2)
    print '(a,*(1x,i0))', 'View =', alternate

    alternate = alternate + 1
    print '(a,*(1x,i0))', 'Target =', values
end program array_view
