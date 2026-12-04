program recording_rule
    implicit none

    integer :: primary, backup, mode
    logical :: primary_ready, backup_ready, maintenance, allowed

    print '(a)', 'Primary Backup Maintenance Allowed'
    do mode = 0, 1
        maintenance = mode == 1
        do primary = 0, 1
            primary_ready = primary == 1
            do backup = 0, 1
                backup_ready = backup == 1
                allowed = (primary_ready .or. backup_ready) .and. .not. maintenance
                print '(l1,3(1x,l1))', primary_ready, backup_ready, maintenance, allowed
            end do
        end do
    end do
end program recording_rule
