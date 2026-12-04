# Functions and subroutines exercises

**Objectives** Return a value from a pure function, use explicit interfaces, and distinguish `intent(in)`, `intent(out)`, and `intent(inout)`.

## Energy trials

Use the pure function to calculate kinetic energy for a 3 kg mass moving at 2 m/s, then for the same mass at 4 m/s. Expect 6 J and 24 J. Call the subroutine for both trials and check that its accumulated value is 30 J even after you attempt to record a negative speed.

## Momentum

Add a pure function for the momentum magnitude `mass_kg * speed_m_s`. Add an `intent(out)` argument to return momentum from the subroutine. Check for 6 and 12 kg m/s in the two trials above and zero in a stationary trial. Test mass 0, speed 1000 m/s, and a speed above 1000 m/s. [Energy example](../../lessons/08-procedures/kinetic_energy.f90)

## Reference solution

Build from the repository root with `./scripts/build_examples.sh 08-procedures`. Run `./build/examples/exercises/08-procedures/trial_momentum`. The [trial solution](trial_momentum.f90) reports energy and momentum of 6 and 6 for the first trial and 24 and 12 for the second. A stationary trial returns zero for both. The negative speed is rejected and the displayed total stays at 30 J. Zero mass and speed 1001 m/s are rejected, and speed 1000 m/s at 3 kg gives 1500000 J and 3000 kg m/s.
