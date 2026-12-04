program identity_transpose
    implicit none

    integer, parameter :: a(2, 3) = reshape([1, 4, 2, 5, 3, 6], [2, 3])
    integer, parameter :: b(3, 2) = reshape([1, 0, 1, 0, 1, 1], [3, 2])
    integer :: eye2(2, 2), eye3(3, 3), transposed(3, 2), i

    eye2 = 0
    eye3 = 0
    do i = 1, size(eye2, 1)
        eye2(i, i) = 1
    end do
    do i = 1, size(eye3, 1)
        eye3(i, i) = 1
    end do

    transposed = transpose(a)
    print '(a,l1)', 'Left identity: ', all(matmul(eye2, a) == a)
    print '(a,l1)', 'Right identity: ', all(matmul(a, eye3) == a)
    print '(a,2(1x,i0))', 'Transpose shape:', shape(transposed)
    do i = 1, size(transposed, 1)
        print '(i0,1x,i0)', transposed(i, :)
    end do
    print '(a,l1)', 'Transpose of product: ', all(transpose(matmul(a, b)) == matmul(transpose(b), transposed))
end program identity_transpose
