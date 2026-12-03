program next_image
    implicit none
    integer :: tag[*]
    integer :: neighbor

    tag = 10 * this_image()
    sync all

    if (this_image() == 1) then
        neighbor = mod(this_image(), num_images()) + 1
        print '(a,i0)', 'Neighbor tag = ', tag[neighbor]
    end if

    sync all
end program next_image
