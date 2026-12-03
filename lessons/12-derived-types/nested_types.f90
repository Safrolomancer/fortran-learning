program nested_types
    implicit none

    type :: address
        character(len=16) :: city
        character(len=8) :: postcode
    end type address

    type :: contact
        character(len=16) :: name
        type(address) :: location
    end type contact
    type(contact) :: person

    person = contact('Ada', address('Dublin', 'D01'))
    print '(a)', trim(person%name) // ' in ' // trim(person%location%city)

    person%location%postcode = 'D02'
    print '(a)', 'Postcode = ' // trim(person%location%postcode)
end program nested_types
