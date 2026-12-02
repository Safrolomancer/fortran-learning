# Functions and subroutines exercises

## Energy trials

Use the pure function to calculate kinetic energy for a 3 kg mass moving at 2 m/s, then for the same mass at 4 m/s. Expect 6 J and 24 J. Call the subroutine for both trials and check that its accumulated value is 30 J even after you attempt to record a negative speed.

## Momentum

Add a pure function for the momentum magnitude `mass_kg * speed_m_s`. Add an `intent(out)` argument to return momentum from the subroutine. Check for 6 and 12 kg m/s in the two trials above and zero in a stationary trial. Test mass 0, speed 1000 m/s, and a speed above 1000 m/s. [Energy example](../../lessons/08-procedures/kinetic_energy.f90)
