program components
    implicit none

    type :: note
        character(len=16) :: title
        logical :: pinned
    end type note
    type(note) :: entry

    entry%title = 'Read chapter'
    entry%pinned = .false.
    print '(a)', 'Title = ' // trim(entry%title)
    print '(a,l1)', 'Pinned before update = ', entry%pinned

    entry%pinned = .true.
    print '(a,l1)', 'Pinned after update = ', entry%pinned
end program components
