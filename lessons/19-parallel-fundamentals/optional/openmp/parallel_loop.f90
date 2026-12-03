program parallel_loop
    implicit none
    integer :: index, square
    integer :: values(4)

    !$omp parallel do default(none) shared(values) private(square)
    do index = 1, size(values)
        square = index * index
        values(index) = square
    end do
    !$omp end parallel do

    print '(a,*(1x,i0))', 'Squares =', values
end program parallel_loop
