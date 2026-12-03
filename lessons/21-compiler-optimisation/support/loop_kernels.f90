module loop_kernels
    use, intrinsic :: iso_fortran_env, only: real64
    implicit none
    private
    public :: column_pass, row_pass, update_grid

    abstract interface
        subroutine update_grid(data, increment)
            import :: real64
            real(real64), contiguous, intent(inout) :: data(:, :)
            real(real64), intent(in) :: increment
        end subroutine update_grid
    end interface
contains
    subroutine column_pass(data, increment)
        real(real64), contiguous, intent(inout) :: data(:, :)
        real(real64), intent(in) :: increment
        integer :: row, column

        do column = 1, size(data, 2)
            do row = 1, size(data, 1)
                data(row, column) = data(row, column) + increment
            end do
        end do
    end subroutine column_pass

    subroutine row_pass(data, increment)
        real(real64), contiguous, intent(inout) :: data(:, :)
        real(real64), intent(in) :: increment
        integer :: row, column

        do row = 1, size(data, 1)
            do column = 1, size(data, 2)
                data(row, column) = data(row, column) + increment
            end do
        end do
    end subroutine row_pass
end module loop_kernels
