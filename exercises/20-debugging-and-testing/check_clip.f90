program check_clip
    implicit none

    if (clip(-1) /= 0) error stop 'Below-range case failed.'
    if (clip(4) /= 4) error stop 'In-range case failed.'
    if (clip(11) /= 10) error stop 'Above-range case failed.'
    print '(a)', 'Clip checks passed.'
contains
    pure integer function clip(value) result(bounded)
        integer, intent(in) :: value
        bounded = max(0, min(value, 10))
    end function clip
end program check_clip
