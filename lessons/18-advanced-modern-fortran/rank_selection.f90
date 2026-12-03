program rank_selection
    implicit none

    call describe(4)
    call describe([2, 5, 8])
    call describe(reshape([1, 2, 3, 4], [2, 2]))
contains
    subroutine describe(values)
        integer, intent(in) :: values(..)

        select rank (values)
        rank (0)
            print '(a,i0)', 'Scalar = ', values
        rank (1)
            print '(a,i0)', 'Vector total = ', sum(values)
        rank default
            print '(a,i0)', 'Other rank = ', rank(values)
        end select
    end subroutine describe
end program rank_selection
