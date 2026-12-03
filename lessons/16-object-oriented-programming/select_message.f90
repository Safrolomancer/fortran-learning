module record_types
    implicit none

    type :: record
        integer :: number
    end type record

    type, extends(record) :: tagged_record
        character(8) :: tag
    end type tagged_record
end module record_types

program select_message
    use record_types, only: record, tagged_record
    implicit none

    call describe(tagged_record(1, 'draft'))
    call describe(record(2))
contains
    subroutine describe(item)
        class(record), intent(in) :: item

        select type (item)
        type is (tagged_record)
            print '(a,a)', 'Tag = ', trim(item%tag)
        class default
            print '(a,i0)', 'Record = ', item%number
        end select
    end subroutine describe
end program select_message
