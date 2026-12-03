program independent_loops
    implicit none
    integer, parameter :: values(*) = [1, 2, 3, 4]
    integer :: sequential(size(values)), independent(size(values)), index

    do index = 1, size(values)
        sequential(index) = 2 * values(index) + 1
    end do

    do concurrent (index = 1:size(values))
        independent(index) = 2 * values(index) + 1
    end do

    print '(a,*(1x,i0))', 'Values =', independent
    print '(a,l1)', 'Results agree = ', all(sequential == independent)
end program independent_loops
