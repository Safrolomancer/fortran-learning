program independent_copy
    implicit none

    type :: note
        character(len=16) :: title
        logical :: archived = .false.
    end type note
    type(note) :: original, backup

    original = note('Chapter 1')
    backup = original
    backup%archived = .true.

    print '(2a,l1)', trim(original%title), ' original archived = ', original%archived
    print '(2a,l1)', trim(backup%title), ' backup archived = ', backup%archived
end program independent_copy
