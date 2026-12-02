module angle_math
    use iso_fortran_env, only: real64
    implicit none
    private
    public :: pi, angle_reading, degrees_to_radians, radians_to_degrees

    real(real64), parameter :: pi = acos(-1.0_real64)
    real(real64), parameter :: radians_per_degree = pi / 180.0_real64

    type :: angle_reading
        integer :: sample_id
        real(real64) :: angle_deg
    end type angle_reading

contains

    pure function degrees_to_radians(degrees) result(radians)
        real(real64), intent(in) :: degrees
        real(real64) :: radians

        radians = degrees * radians_per_degree
    end function degrees_to_radians

    pure function radians_to_degrees(radians) result(degrees)
        real(real64), intent(in) :: radians
        real(real64) :: degrees

        degrees = radians / radians_per_degree
    end function radians_to_degrees
end module angle_math
