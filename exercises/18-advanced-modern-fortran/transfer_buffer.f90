program transfer_buffer
    use, intrinsic :: iso_fortran_env, only: int64
    implicit none
    integer(int64), allocatable :: pending(:), current(:)

    pending = [100_int64, 200_int64]
    current = [1_int64]
    call move_alloc(pending, current)

    print '(a,l1)', 'Pending allocated = ', allocated(pending)
    print '(a,i0)', 'Current sum = ', sum(current)
end program transfer_buffer
