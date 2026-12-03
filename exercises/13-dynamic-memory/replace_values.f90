program replace_values
    implicit none

    integer, allocatable :: values(:)

    allocate(values(2), source=1)
    print '(a,l1)', 'Allocated before call = ', allocated(values)
    call reset(values, 3)
    print '(a,*(1x,i0))', 'New values =', values

contains

    subroutine reset(array, length)
        integer, allocatable, intent(out) :: array(:)
        integer, intent(in) :: length

        print '(a,l1)', 'Allocated on entry = ', allocated(array)
        allocate(array(length), source=0)
    end subroutine reset
end program replace_values
