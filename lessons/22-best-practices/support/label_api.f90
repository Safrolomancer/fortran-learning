module label_api
    implicit none (type, external)
    private
    public :: display_label

contains
    pure function display_label(text) result(label)
        character(*), intent(in) :: text
        character(:), allocatable :: label

        label = 'Item ' // trim(adjustl(text))
    end function display_label
end module label_api
