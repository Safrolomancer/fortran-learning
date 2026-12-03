program type_arrays
    implicit none

    type :: task
        character(len=12) :: title
        logical :: done
    end type task
    type(task) :: tasks(3)

    tasks = [task('Draft', .true.), task('Review', .false.), task('Submit', .false.)]
    print '(a,i0)', 'Done before review = ', count(tasks%done)

    tasks(2)%done = .true.
    print '(a)', 'Updated = ' // trim(tasks(2)%title)
    print '(a,i0)', 'Done after review = ', count(tasks%done)
end program type_arrays
