program uninitialized_value
    implicit none
    integer :: total

    if (total > 0) print '(a)', 'Positive total'
end program uninitialized_value
