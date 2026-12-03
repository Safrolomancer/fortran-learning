program local_lifetime
    implicit none

    call use_buffer(2)
    call use_buffer(3)

contains

    subroutine use_buffer(length)
        integer, intent(in) :: length
        integer, allocatable :: buffer(:)

        print '(a,l1)', 'Allocated on entry = ', allocated(buffer)
        allocate(buffer(length), source=0)
        print '(a,i0)', 'Buffer size = ', size(buffer)
    end subroutine use_buffer
end program local_lifetime
