module name_format
    implicit none (type, external)
    private
    public :: normalize

contains
    pure function normalize(text) result(name)
        character(*), intent(in) :: text
        character(:), allocatable :: name
        name = trim(adjustl(text))
    end function normalize
end module name_format

program normalize_name
    use name_format, only: normalize
    implicit none (type, external)

    if (normalize('  Ada  ') /= 'Ada') error stop 'Expected a trimmed name.'
    if (len(normalize('   ')) /= 0) error stop 'Expected an empty string.'
    print '(a)', 'Name checks passed.'
end program normalize_name
