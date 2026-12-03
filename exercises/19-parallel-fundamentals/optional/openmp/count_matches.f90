program count_matches
    implicit none
    integer, parameter :: values(*) = [2, 8, 1, 4, 9]
    integer :: index, matches

    matches = 0
    !$omp parallel do default(none) reduction(+:matches)
    do index = 1, size(values)
        if (values(index) >= 5) matches = matches + 1
    end do
    !$omp end parallel do

    print '(a,i0)', 'Matches = ', matches
end program count_matches
