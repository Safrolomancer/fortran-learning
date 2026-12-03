program synchronized_counter
    use omp_lib, only: omp_get_thread_num
    implicit none
    integer :: count

    count = 0
    !$omp parallel default(none) shared(count)
    !$omp atomic update
    count = count + 1

    !$omp barrier
    if (omp_get_thread_num() == 0) print '(a,i0)', 'Completed updates = ', count
    !$omp end parallel
end program synchronized_counter
