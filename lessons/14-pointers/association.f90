program association
    implicit none

    integer, target :: value
    integer, pointer :: view

    value = 12
    nullify(view)
    print '(a,l1)', 'Initially associated = ', associated(view)

    view => value
    print '(a,l1)', 'Associated with value = ', associated(view, value)
    if (associated(view)) print '(a,i0)', 'Value through pointer = ', view

    nullify(view)
    print '(a,l1)', 'After NULLIFY = ', associated(view)
    print '(a,i0)', 'Target still holds = ', value
end program association
