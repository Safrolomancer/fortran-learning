program combine_tags
    implicit none

    type :: tag
        character(8) :: text
    end type tag

    interface operator(.join.)
        procedure :: join_tags
    end interface

    type(tag) :: combined

    combined = tag('unit') .join. tag('1')
    print '(a,a)', 'Tag = ', trim(combined%text)
contains
    function join_tags(left, right) result(output)
        type(tag), intent(in) :: left, right
        type(tag) :: output
        output%text = trim(left%text) // '-' // trim(right%text)
    end function join_tags
end program combine_tags
