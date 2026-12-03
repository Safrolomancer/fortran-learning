program first_value
    implicit none

    interface first
        procedure :: first_integer, first_character
    end interface first

    print '(a,i0)', 'First integer = ', first([4, 8])
    print '(a,a)', 'First character = ', first('Fortran')
contains
    integer function first_integer(values) result(value)
        integer, intent(in) :: values(:)
        value = values(1)
    end function first_integer

    character function first_character(text) result(value)
        character(*), intent(in) :: text
        value = text(1:1)
    end function first_character
end program first_value
