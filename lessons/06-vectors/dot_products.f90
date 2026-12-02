program dot_products
    use iso_fortran_env, only: real64
    implicit none

    real(real64), parameter :: a(3) = [3.0_real64, 4.0_real64, 0.0_real64]
    real(real64), parameter :: b(3) = [0.0_real64, 5.0_real64, 0.0_real64]
    real(real64), parameter :: perpendicular(3) = [0.0_real64, 0.0_real64, 1.0_real64]

    call report_dot('Positive dot product', a, b)
    call report_dot('Orthogonal dot product', a, perpendicular)
    call report_dot('Mismatched vectors', a, b(:2))

contains

    subroutine report_dot(label, left, right)
        character(*), intent(in) :: label
        real(real64), intent(in) :: left(:), right(:)
        real(real64) :: manual_dot
        integer :: i

        if (size(left) /= size(right)) then
            print '(a)', label // ': vectors must have equal sizes.'
            return
        end if

        manual_dot = 0.0_real64
        do i = 1, size(left)
            manual_dot = manual_dot + left(i) * right(i)
        end do

        print '(a,2(1x,f6.2))', label // ' (intrinsic, loop):', dot_product(left, right), manual_dot
    end subroutine report_dot
end program dot_products
