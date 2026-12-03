program check_profiles
    implicit none
    integer :: values(4) = [1, 2, 3, 4], index

    do index = 1, size(values)
        values(index) = values(index) * index
    end do

    if (sum(values) /= 30) error stop 'Unexpected profile checksum.'
    print '(a,i0)', 'Checksum = ', sum(values)
end program check_profiles
