program summation
    implicit none

    integer, parameter :: n = 10
    integer :: i, total

    total = 0
    do i = 1, n
        total = total + i
    end do

    print '(a,i0)', 'Loop sum: ', total
    print '(a,i0)', 'Formula sum: ', n * (n + 1) / 2
end program summation
