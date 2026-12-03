program first_unread
    implicit none

    type :: article
        character(len=12) :: title
        logical :: read
    end type article
    type(article) :: entries(3)
    integer :: position

    entries = [article('Intro', .true.), article('Types', .false.), article('Summary', .false.)]
    position = findloc(entries%read, .false., dim=1)
    if (position /= 0) print '(a)', 'First unread = ' // trim(entries(position)%title)

    entries%read = .true.
    position = findloc(entries%read, .false., dim=1)
    if (position == 0) print '(a)', 'All articles read.'
end program first_unread
