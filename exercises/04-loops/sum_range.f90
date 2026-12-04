program sum_range
    implicit none

    integer, parameter :: n = 25
    integer :: value, total, odd_total

    total = 0
    do value = 1, n
        total = total + value
    end do

    odd_total = 0
    do value = 1, n, 2
        odd_total = odd_total + value
    end do

    print '(a,i0)', 'Loop sum: ', total
    print '(a,i0)', 'Formula sum: ', n * (n + 1) / 2
    print '(a,i0)', 'Odd sum: ', odd_total
end program sum_range
