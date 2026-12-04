program matrix_operations
    implicit none

    ! Reshape fills the first column before moving to the next.
    integer, parameter :: a(2, 3) = reshape([1, 4, 2, 5, 3, 6], [2, 3])
    integer, parameter :: b(3, 2) = reshape([7, 9, 11, 8, 10, 12], [3, 2])
    integer :: increments(2, 3), identity(3, 3), i
    integer, allocatable :: manual(:, :)

    increments = 1
    identity = 0
    do i = 1, size(identity, 1)
        identity(i, i) = 1
    end do

    call print_matrix('A plus increments', a + increments)
    call print_matrix('Row increments', spread([10, 20], dim=2, ncopies=size(a, 2)))
    call print_matrix('Transpose of A', transpose(a))
    call print_matrix('A times identity', matmul(a, identity))
    call print_matrix('A times B (matmul)', matmul(a, b))

    call multiply(a, b, manual)
    call print_matrix('A times B (manual)', manual)
    call multiply(a, a, manual)
    if (.not. allocated(manual)) print '(a)', 'Incompatible matrix shapes rejected.'

contains

    subroutine multiply(left, right, product)
        integer, intent(in) :: left(:, :), right(:, :)
        integer, allocatable, intent(out) :: product(:, :)
        integer :: row, column, k

        if (size(left, 2) /= size(right, 1)) return

        allocate(product(size(left, 1), size(right, 2)))
        product = 0
        do column = 1, size(right, 2)
            do row = 1, size(left, 1)
                do k = 1, size(left, 2)
                    product(row, column) = product(row, column) + left(row, k) * right(k, column)
                end do
            end do
        end do
    end subroutine multiply

    subroutine print_matrix(label, matrix)
        character(*), intent(in) :: label
        integer, intent(in) :: matrix(:, :)
        integer :: row

        print '(a,1x,i0,a,i0)', label, size(matrix, 1), 'x', size(matrix, 2)
        do row = 1, size(matrix, 1)
            print '(*(1x,i0))', matrix(row, :)
        end do
    end subroutine print_matrix
end program matrix_operations
