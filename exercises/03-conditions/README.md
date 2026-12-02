# Conditions exercises

## Measurement validation

Read a pressure in kPa. Print a separate message for invalid numeric input, input outside the example interval `[80, 120]`, and input within it. Use `iostat` and `ieee_is_finite`. Check `oops`, `NaN`, `79.9`, `80`, `120`, and `120.1`. [Measurement validation example](../../lessons/03-conditions/measurement_validation.f90)

## Temperature classification

Classify a finite Celsius temperature below `0` as below freezing, `[0, 30)` as moderate, and `30` or higher as hot. Extend the example with a separate category starting at `40` °C. Check `-1`, `0`, `29.9`, `30`, `39.9`, and `40`, plus `-274` as invalid. [Classification example](../../lessons/03-conditions/temperature_classification.f90)

## Logical expressions

Record a reading if at least one of two sensors is ready and maintenance mode is off. Write a truth table for all eight combinations before coding. When maintenance is off, three combinations should allow recording. When maintenance is on, all four combinations should block it. [Logical expressions example](../../lessons/03-conditions/logical_expressions.f90)

## Scientific calculator

Use `select case` to implement addition, subtraction, multiplication, division, square root, and natural logarithm. Check `9 / 4 = 2.25`, `sqrt(25) = 5`, and `log(1) = 0`. Handle a zero divisor, negative square root, nonpositive logarithm argument, and unknown operation with specific messages. [Calculator example](../../lessons/03-conditions/scientific_calculator.f90)
