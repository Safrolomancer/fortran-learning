program submodule_report
    use doubling_api, only: twice
    implicit none

    print '(a,i0)', 'Doubled = ', twice(6)
end program submodule_report
