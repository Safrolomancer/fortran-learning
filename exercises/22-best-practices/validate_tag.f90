program validate_tag
    implicit none
    character(*), parameter :: allowed_letters = 'abcdefghijklmnopqrstuvwxyz'

    if (.not. is_valid('draft')) error stop 'Expected a valid tag.'
    if (is_valid('')) error stop 'An empty tag should be rejected.'
    if (is_valid('Draft1')) error stop 'Only lowercase letters are accepted.'
    print '(a)', 'Tag checks passed.'
contains
    pure logical function is_valid(tag) result(valid)
        character(*), intent(in) :: tag
        valid = len(tag) > 0 .and. verify(tag, allowed_letters) == 0
    end function is_valid
end program validate_tag
