program image_values
    implicit none
    integer :: slot[*]
    integer :: image, total

    slot = this_image()
    sync all

    if (this_image() == 1) then
        total = 0
        do image = 1, num_images()
            total = total + slot[image]
        end do
        print '(a,i0)', 'Images = ', num_images()
        print '(a,i0)', 'Total = ', total
    end if

    sync all
end program image_values
