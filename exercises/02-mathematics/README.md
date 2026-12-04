# Mathematics exercises

**Objectives** Select numeric kinds, distinguish integer and real arithmetic, call mathematical intrinsics, and compare floating-point results with tolerances.

## Circle area

Read a radius in meters and compute the area and circumference. Define `pi` as `acos(-1.0_real64)`. For `r = 3` m, expect approximately `28.27433388` m² and `18.84955592` m. For zero radius both results should be zero. Reject negative radii. [Circle area example](../../lessons/02-mathematics/circle_area.f90)

## Unit conversions

Extend the distance converter to convert feet back to meters. Use the international foot, exactly `0.3048` m. Check that `3` ft gives `0.9144` m and that `1` m round-trips within `1e-12` m. For the temperature converter, check that `-40` °C gives `-40` °F and `233.15` K. [Unit conversion example](../../lessons/02-mathematics/unit_conversion.f90)

## Mathematical functions

Convert 30° to radians and compute its sine and cosine. Check for approximately `0.5` and `0.8660254`. Also compute `sqrt(81)` using a real argument and `log(exp(2.0_real64))`. Compare the results with `9` and `2` using an absolute tolerance of `1e-6`. [Mathematical functions example](../../lessons/02-mathematics/math_functions.f90)

## Numerical precision

Compute `1/7` separately in `real32` and `real64`, with real literals of the intended kind. Print 17 decimal places and each kind's `epsilon`. Convert the single-precision result to `real64` and compare it with the original double-precision result. On IEEE binary32 and binary64, the absolute difference is about `6.39e-9`. Compare storage-size kinds with kinds selected by precision or range. [Precision example](../../lessons/02-mathematics/precision.f90) · [Kind selection example](../../lessons/02-mathematics/kind_selection.f90)

## Reference solution

Build from the repository root with `./scripts/build_examples.sh 02-mathematics`. Run `./build/examples/exercises/02-mathematics/math_checks` to see the [mathematical functions solution](math_checks.f90).

```text
Sine: 0.5000000
Cosine: 0.8660254
Square root: 9.0
Logarithm: 2.0
```
