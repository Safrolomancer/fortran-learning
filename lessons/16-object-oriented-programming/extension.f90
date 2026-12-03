module ticket_types
    implicit none

    type :: ticket
        integer :: number
    end type ticket

    type, extends(ticket) :: named_ticket
        character(8) :: owner
    end type named_ticket
end module ticket_types

program extension
    use ticket_types, only: named_ticket, ticket
    implicit none
    type(named_ticket) :: entry

    entry%ticket = ticket(7)
    entry%owner = 'Ada'
    print '(a,i0)', 'Inherited number = ', entry%number
    print '(a,a)', 'Owner = ', trim(entry%owner)
end program extension
