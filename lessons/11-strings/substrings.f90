program substrings
    implicit none

    character(len=*), parameter :: path = 'notes/drafts/intro'
    integer :: separator

    print '(a,i0)', 'First slash = ', index(path, '/')
    separator = index(path, '/', back=.true.)
    if (separator > 0) then
        print '(a)', 'Folder = ' // path(:separator - 1)
        print '(a)', 'Name = ' // path(separator + 1:)
    end if
    print '(a,i0)', 'Missing dot = ', index(path, '.')
end program substrings
