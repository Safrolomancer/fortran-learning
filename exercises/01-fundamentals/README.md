# Fundamentals exercises

**Objectives** Practise declarations, named constants, intrinsic types, and formatted input and output.

## Formatted output

Print sample ID `12` and temperature `21.375` °C on two lines. Use `I0` for the ID and `F6.2` for the temperature. Check that the output displays `12` and `21.38` with the correct labels and units. [Formatted output example](../../lessons/01-fundamentals/formatted_output.f90)

## Variables and constants

Declare `seconds_per_minute` as an integer `parameter` and `minutes` as an integer variable. Assign `3` to `minutes`, then print the duration in seconds. Change the input to `0` and `15`. The expected values are `180`, `0`, and `900` seconds. [Variables example](../../lessons/01-fundamentals/variables.f90)

## Data types

Represent a station name, an integer sample count, a temperature with a fractional part, and a calibration flag. Set their values to `Station A`, `8`, `19.25`, and `.true.` respectively. Print them with labels. As an extension, store the complex number `(3.0, 4.0)` and use `abs` to verify its magnitude is `5`. [Data types example](../../lessons/01-fundamentals/data_types.f90)

## User input and output

Read a full station name of up to 50 characters on one line and a pressure in kPa on the next. Use `(A)` to read the name and `trim` when you print it. Enter `North Lab` and `101.25`, then check that the full name and numeric value appear. Add `iostat` and try entering `unknown` for the pressure. [Input example](../../lessons/01-fundamentals/input_output.f90)

## Reference solution

Build from the repository root with `./scripts/build_examples.sh 01-fundamentals`. Run `./build/examples/exercises/01-fundamentals/format_sample` to check the [formatted output solution](format_sample.f90).

```text
Sample: 12
Temperature: 21.38 deg C
```

The [original introduction program](introduction.f90) is recorded in the [learning log](../../LEARNING_LOG.md).
