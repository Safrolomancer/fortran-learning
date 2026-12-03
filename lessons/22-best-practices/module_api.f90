program module_api
    use label_api, only: display_label
    implicit none (type, external)

    print '(a)', display_label('  12  ')
end program module_api
