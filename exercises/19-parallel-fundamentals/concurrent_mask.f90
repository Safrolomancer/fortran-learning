program concurrent_mask
    implicit none
    integer, parameter :: values(*) = [-2, 4, 0, 3]
    integer :: output(size(values)), index

    output = 0
    do concurrent (index = 1:size(values), values(index) > 0)
        output(index) = 2 * values(index)
    end do

    print '(a,*(1x,i0))', 'Values =', output
end program concurrent_mask
