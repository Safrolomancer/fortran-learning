module vector_kernel
    use, intrinsic :: iso_fortran_env, only: real64
    implicit none
    private
    public :: add_one

contains
    pure subroutine add_one(values)
        real(real64), contiguous, intent(inout) :: values(:)
        integer :: index

        do index = 1, size(values)
            values(index) = values(index) + 1.0_real64
        end do
    end subroutine add_one
end module vector_kernel
