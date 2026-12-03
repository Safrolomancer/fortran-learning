module notebook_types
    implicit none
    private
    public :: notebook

    type :: notebook
        character(12), public :: title = 'Draft'
        integer, private :: pages = 0
    contains
        procedure, public :: add_page
        procedure, public :: page_count
    end type notebook
contains
    subroutine add_page(self)
        class(notebook), intent(inout) :: self
        self%pages = self%pages + 1
    end subroutine add_page

    integer function page_count(self) result(count)
        class(notebook), intent(in) :: self
        count = self%pages
    end function page_count
end module notebook_types

program encapsulation
    use notebook_types, only: notebook
    implicit none
    type(notebook) :: notes

    notes%title = 'Fortran'
    call notes%add_page()
    print '(a,a)', 'Title = ', trim(notes%title)
    print '(a,i0)', 'Pages = ', notes%page_count()
end program encapsulation
