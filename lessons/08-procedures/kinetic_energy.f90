program energy_trials
    use iso_fortran_env, only: real64
    use ieee_arithmetic, only: ieee_is_finite, ieee_quiet_nan, ieee_value
    implicit none

    real(real64) :: energy_j, total_j
    logical :: valid

    total_j = 0.0_real64
    call record_trial(2.0_real64, 3.0_real64, energy_j, total_j, valid)
    if (valid) print '(a,f6.2)', 'First trial in J: ', energy_j
    call record_trial(4.0_real64, 2.0_real64, energy_j, total_j, valid)
    if (valid) print '(a,f6.2)', 'Second trial in J: ', energy_j
    call record_trial(4.0_real64, 0.0_real64, energy_j, total_j, valid)
    if (valid) print '(a,f6.2)', 'Stationary trial in J: ', energy_j

    call record_trial(-1.0_real64, 2.0_real64, energy_j, total_j, valid)
    if (.not. valid) print '(a)', 'Negative mass rejected.'
    call record_trial(1.0_real64, ieee_value(0.0_real64, ieee_quiet_nan), energy_j, total_j, valid)
    if (.not. valid) print '(a)', 'Missing speed rejected.'

    print '(a,f6.2)', 'Total in J: ', total_j

contains

    pure function kinetic_energy(mass_kg, speed_m_s) result(energy_j)
        real(real64), intent(in) :: mass_kg, speed_m_s
        real(real64) :: energy_j

        energy_j = 0.5_real64 * mass_kg * speed_m_s**2
    end function kinetic_energy

    pure subroutine record_trial(mass_kg, speed_m_s, energy_j, total_j, valid)
        real(real64), intent(in) :: mass_kg, speed_m_s
        real(real64), intent(out) :: energy_j
        real(real64), intent(inout) :: total_j
        logical, intent(out) :: valid
        real(real64), parameter :: max_mass_kg = 1000.0_real64, max_speed_m_s = 1000.0_real64

        energy_j = 0.0_real64
        valid = .false.
        if (.not. ieee_is_finite(mass_kg) .or. .not. ieee_is_finite(speed_m_s)) return
        if (mass_kg <= 0.0_real64 .or. mass_kg > max_mass_kg) return
        if (speed_m_s < 0.0_real64 .or. speed_m_s > max_speed_m_s) return

        energy_j = kinetic_energy(mass_kg, speed_m_s)
        total_j = total_j + energy_j
        valid = .true.
    end subroutine record_trial
end program energy_trials
