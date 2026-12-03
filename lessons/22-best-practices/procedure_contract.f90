program procedure_contract
    implicit none (type, external)

    print '(a,i0)', 'Positive count = ', count_above([-1, 0, 3, 5], 0)
contains
    pure integer function count_above(values, threshold) result(matches)
        integer, intent(in) :: values(:), threshold

        matches = count(values > threshold)
    end function count_above
end program procedure_contract
