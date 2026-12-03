program constructors
    implicit none

    type :: label
        integer :: id
        character(len=12) :: text
        logical :: visible = .true.
    end type label
    type(label) :: first, second

    first = label(1, 'draft', .false.)
    second = label(text='review', id=2)

    print '(i0,2a,l1)', first%id, ' ' // trim(first%text), ' visible = ', first%visible
    print '(i0,2a,l1)', second%id, ' ' // trim(second%text), ' visible = ', second%visible
end program constructors
