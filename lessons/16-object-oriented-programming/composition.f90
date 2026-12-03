program composition
    implicit none

    type :: label
        character(16) :: text
    end type label

    type :: folder
        type(label) :: name
        integer :: items
    end type folder

    type(folder) :: notes

    notes = folder(label('Notes'), 2)
    print '(a,a)', 'Folder label = ', trim(notes%name%text)
    print '(a,i0)', 'Items = ', notes%items
end program composition
