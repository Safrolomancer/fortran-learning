program c_interop
    use, intrinsic :: iso_c_binding, only: c_int
    implicit none

    interface
        function c_absolute(value) bind(c, name='abs') result(magnitude)
            import :: c_int
            integer(c_int), value :: value
            integer(c_int) :: magnitude
        end function c_absolute
    end interface

    print '(a,i0)', 'C abs = ', c_absolute(-7_c_int)
end program c_interop
