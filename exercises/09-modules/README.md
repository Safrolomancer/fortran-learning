# Modules exercises

**Objectives** Use a module's public interface, select imports, and compile dependencies before their callers.

## Angle conversions

Build the module and driver separately using the compilation guide. Add a second reading of `-45` degrees to the driver. Convert it to radians and back. Expect approximately `-0.7853981634` radians and an absolute round-trip error below `1e-12` degrees. [Compilation guide](../../docs/COMPILATION_GUIDE.md)

## Module interface

Add a pure `turns_to_radians` function and export it through the module's `public` list. Import it with `use angle_math, only:` and check that 1.5 turns gives `3*pi`. Temporarily try importing the private conversion factor and observe the compilation error. Restore the public imports and rebuild the module before the driver. [Angle module](../../lessons/09-modules/angle_math.f90)

## Reference solution

Build both the module and its callers from the repository root with `./scripts/build_examples.sh 09-modules`. Run `./build/examples/exercises/09-modules/angle_round_trip` to check the [angle conversion solution](angle_round_trip.f90). It prints radians of `-0.7853981634` and degrees of `-45.0`.
