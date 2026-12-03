program report_value
    implicit none

    call describe(5)
    call describe('draft')
    call describe(.true.)
contains
    subroutine describe(value)
        class(*), intent(in) :: value

        select type (value)
        type is (integer)
            print '(a,i0)', 'Integer = ', value
        type is (character(*))
            print '(a,a)', 'Text = ', value
        class default
            print '(a)', 'Unsupported type'
        end select
    end subroutine describe
end program report_value
