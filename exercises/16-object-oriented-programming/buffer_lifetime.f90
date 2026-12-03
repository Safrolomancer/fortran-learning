module buffer_types
    implicit none

    type :: buffer
        integer, allocatable :: values(:)
    contains
        final :: report_size
    end type buffer
contains
    subroutine report_size(item)
        type(buffer), intent(inout) :: item
        if (allocated(item%values)) print '(a,i0)', 'Releasing elements = ', size(item%values)
    end subroutine report_size
end module buffer_types

program buffer_lifetime
    use buffer_types, only: buffer
    implicit none
    type(buffer), allocatable :: data

    allocate(data)
    data%values = [2, 4, 6]
    deallocate(data)
    print '(a,l1)', 'Allocated = ', allocated(data)
end program buffer_lifetime
