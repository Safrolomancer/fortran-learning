module message_types
    implicit none

    type :: message
        character(8) :: caption = 'Message'
    contains
        procedure :: label
    end type message

    type, extends(message) :: reminder
        character(8) :: topic = 'Reminder'
    contains
        procedure :: label => reminder_label
    end type reminder
contains
    function label(self) result(text)
        class(message), intent(in) :: self
        character(8) :: text
        text = self%caption
    end function label

    function reminder_label(self) result(text)
        class(reminder), intent(in) :: self
        character(8) :: text
        text = self%topic
    end function reminder_label
end module message_types

program overriding
    use message_types, only: message, reminder
    implicit none

    call show(message())
    call show(reminder())
contains
    subroutine show(item)
        class(message), intent(in) :: item
        print '(a)', trim(item%label())
    end subroutine show
end program overriding
