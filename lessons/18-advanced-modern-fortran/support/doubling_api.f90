module doubling_api
    implicit none
    private
    public :: twice

    interface
        module integer function twice(value) result(output)
            integer, intent(in) :: value
        end function twice
    end interface
end module doubling_api
