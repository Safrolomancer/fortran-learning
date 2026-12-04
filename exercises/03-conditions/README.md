# Conditions exercises

**Objectives** Write logical expressions, choose among branches, and check boundaries and input errors.

## Measurement validation

Read a pressure in kPa. Use `iostat` and `ieee_is_finite`. For `oops` and `NaN`, print `Invalid reading`. For `79.9` and `120.1`, print `Outside the example range`. Both `80` and `120` should print `Within the example range`. [Measurement validation example](../../lessons/03-conditions/measurement_validation.f90)

## Temperature classification

Classify a finite Celsius temperature below `0` as below freezing, `[0, 30)` as moderate, and `30` or higher as hot. Extend the example with a separate category starting at `40` °C. Check `-1`, `0`, `29.9`, `30`, `39.9`, and `40`, plus `-274` as invalid. [Classification example](../../lessons/03-conditions/temperature_classification.f90)

## Logical expressions

Record a reading if at least one of two sensors is ready and maintenance mode is off. Write a truth table for all eight combinations before coding. When maintenance is off, three combinations should allow recording. When maintenance is on, all four combinations should block it. [Logical expressions example](../../lessons/03-conditions/logical_expressions.f90)

## Scientific calculator

Use `select case` to implement addition, subtraction, multiplication, division, square root, and natural logarithm. Check `9 / 4 = 2.25`, `sqrt(25) = 5`, and `log(1) = 0`. Handle a zero divisor, negative square root, nonpositive logarithm argument, and unknown operation with specific messages. [Calculator example](../../lessons/03-conditions/scientific_calculator.f90)

## Reference solution

Build from the repository root with `./scripts/build_examples.sh 03-conditions`. Run `./build/examples/exercises/03-conditions/recording_rule`. The [logical expression solution](recording_rule.f90) uses counted loops, covered in topic 04, to print all truth table rows.

```text
Primary Backup Maintenance Allowed
F F F F
F T F T
T F F T
T T F T
F F T F
F T T F
T F T F
T T T F
```
