program logical_expressions
    implicit none

    logical :: sensor_ready, backup_ready, maintenance, can_record

    sensor_ready = .false.
    backup_ready = .true.
    maintenance = .false.

    can_record = (sensor_ready .or. backup_ready) .and. .not. maintenance
    print '(a,l1)', 'Recording allowed: ', can_record
end program logical_expressions
