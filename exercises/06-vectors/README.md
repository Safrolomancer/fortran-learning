# Vectors exercises

**Objectives** Use array expressions for vector arithmetic, check shape and magnitude, and compute dot and cross products.

## Displacements and directions

For displacements `a = [2, -2, 1]` m and `b = [1, 2, 2]` m, compute `a + b`, `a - b`, and `3*a`. Both displacements have length 3 m. Normalize them, check that each unit vector has length 1 within `1e-12`, and compute the angle. Both dot product implementations should return 0 and the angle should be 90°. Try passing a two-element section into one dot product argument and check that it is rejected. [Dot product example](../../lessons/06-vectors/dot_products.f90)

## Torque

Apply a force of `[0, 4, 0]` N at displacement `[2, 0, 0]` m from a pivot. Compute the cross product and check that the torque is `[0, 0, 8]` N m. Swap the operands and verify the sign reversal. Try a zero force and check that direction and angle calculations reject it. [Vector geometry example](../../lessons/06-vectors/vector_geometry.f90)

## Reference solution

Build from the repository root with `./scripts/build_examples.sh 06-vectors`. Run `./build/examples/exercises/06-vectors/torque`. The [cross product solution](torque.f90) uses small exact integer inputs.

```text
Torque in N m: 0 0 8
Swapped in N m: 0 0 -8
```
