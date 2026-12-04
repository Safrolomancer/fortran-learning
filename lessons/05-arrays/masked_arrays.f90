program masked_arrays
    implicit none

    integer, parameter :: values(*) = [4, -1, 7, -3]
    logical, parameter :: positive(*) = values > 0
    integer :: doubled(size(values)), selected(count(positive))

    where (positive)
        doubled = 2 * values
    elsewhere
        doubled = 0
    end where

    selected = pack(values, positive)
    print '(a,*(1x,i0))', 'Doubled positives =', doubled
    print '(a,*(1x,i0))', 'Packed positives =', selected
    print '(a,*(1x,i0))', 'Restored positions =', unpack(selected, positive, 0)
end program masked_arrays
