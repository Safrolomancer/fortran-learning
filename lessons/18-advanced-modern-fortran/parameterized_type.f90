program parameterized_type
    use, intrinsic :: iso_fortran_env, only: real32, real64
    implicit none

    type :: sample(value_kind)
        integer, kind :: value_kind = real64
        real(value_kind) :: value
    end type sample

    type(sample(real32)) :: narrow
    type(sample(real64)) :: wide

    narrow%value = 1.5_real32
    wide%value = 1.5_real64
    print '(a,l1)', 'Higher decimal precision = ', precision(wide%value) > precision(narrow%value)
end program parameterized_type
