program thread_team
    use omp_lib, only: omp_get_num_threads, omp_get_thread_num
    implicit none
    integer :: team_size

    team_size = 0
    !$omp parallel default(none) shared(team_size)
    if (omp_get_thread_num() == 0) team_size = omp_get_num_threads()
    !$omp end parallel

    print '(a,i0)', 'Threads in team = ', team_size
end program thread_team
