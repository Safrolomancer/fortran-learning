module pair_operations
    implicit none

    type :: pair
        integer :: first, second
    end type pair

    interface operator(+)
        module procedure add_pairs
    end interface
contains
    pure function add_pairs(left, right) result(total)
        type(pair), intent(in) :: left, right
        type(pair) :: total
        total = pair(left%first + right%first, left%second + right%second)
    end function add_pairs
end module pair_operations

program defined_operator
    use pair_operations, only: pair, operator(+)
    implicit none
    type(pair) :: total

    total = pair(1, 2) + pair(3, 5)
    print '(a,i0,1x,i0)', 'Pair = ', total%first, total%second
end program defined_operator
