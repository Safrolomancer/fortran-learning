program trial_momentum
    use iso_fortran_env, only: real64
    implicit none

    real(real64) :: total_j

    total_j = 0.0_real64
    call show_trial(3.0_real64, 2.0_real64)
    call show_trial(3.0_real64, 4.0_real64)
    call show_trial(3.0_real64, 0.0_real64)
    call show_trial(3.0_real64, -1.0_real64)
    print '(a,f4.1)', 'Total in J: ', total_j
    call show_trial(0.0_real64, 2.0_real64)
    call show_trial(3.0_real64, 1000.0_real64)
    call show_trial(3.0_real64, 1001.0_real64)

contains

    subroutine show_trial(mass_kg, speed_m_s)
        real(real64), intent(in) :: mass_kg, speed_m_s
        real(real64) :: energy_j, momentum_kg_m_s
        logical :: accepted

        call record_trial(mass_kg, speed_m_s, total_j, energy_j, momentum_kg_m_s, accepted)
        if (accepted) then
            print '(a,f0.1,a,f0.1)', 'Energy in J: ', energy_j, ', momentum in kg m/s: ', momentum_kg_m_s
        else
            print '(a)', 'Trial rejected.'
        end if
    end subroutine show_trial

    pure real(real64) function momentum(mass_kg, speed_m_s)
        real(real64), intent(in) :: mass_kg, speed_m_s

        momentum = mass_kg * speed_m_s
    end function momentum

    pure real(real64) function kinetic_energy(mass_kg, speed_m_s)
        real(real64), intent(in) :: mass_kg, speed_m_s

        kinetic_energy = 0.5_real64 * mass_kg * speed_m_s**2
    end function kinetic_energy

    pure subroutine record_trial(mass_kg, speed_m_s, total, energy, momentum_value, valid)
        real(real64), intent(in) :: mass_kg, speed_m_s
        real(real64), intent(inout) :: total
        real(real64), intent(out) :: energy, momentum_value
        logical, intent(out) :: valid

        energy = 0.0_real64
        momentum_value = 0.0_real64
        valid = mass_kg > 0.0_real64 .and. mass_kg <= 1000.0_real64 .and. &
                speed_m_s >= 0.0_real64 .and. speed_m_s <= 1000.0_real64
        if (.not. valid) return

        energy = kinetic_energy(mass_kg, speed_m_s)
        momentum_value = momentum(mass_kg, speed_m_s)
        total = total + energy
    end subroutine record_trial
end program trial_momentum
