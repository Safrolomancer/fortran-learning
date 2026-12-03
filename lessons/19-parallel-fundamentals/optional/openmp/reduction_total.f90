program reduction_total
    implicit none
    integer, parameter :: values(*) = [2, 4, 6, 8]
    integer :: index, total

    total = 0
    !$omp parallel do default(none) reduction(+:total)
    do index = 1, size(values)
        total = total + values(index)
    end do
    !$omp end parallel do

    print '(a,i0)', 'Total = ', total
end program reduction_total
