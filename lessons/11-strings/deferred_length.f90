program deferred_length
    implicit none

    character(len=:), allocatable :: label

    label = 'Draft'
    print '(a,i0)', label // ' length = ', len(label)

    label = 'Final draft'
    print '(a,i0)', label // ' length = ', len(label)
end program deferred_length
