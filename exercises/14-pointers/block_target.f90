program block_target
    implicit none

    block
        integer, target :: temporary
        integer, pointer :: selected

        nullify(selected)
        print '(a,l1)', 'Associated on entry = ', associated(selected)
        temporary = 30
        selected => temporary
        print '(a,i0)', 'Value in block = ', selected
        nullify(selected)
        print '(a,l1)', 'Associated before exit = ', associated(selected)
    end block
end program block_target
