# Fortran best practices exercises

Build the solutions with `./scripts/build_examples.sh 22-best-practices`.

## Keep the public API small

Expose a single pure procedure that removes surrounding blanks from a name and returns a string that fits. Test `'  Ada  '` and an all-blank input. Expect `Name checks passed.`. [Worked solution](normalize_name.f90)

## Document and validate a tag

Write a pure predicate for a nonempty tag containing only lowercase ASCII letters. Test a valid tag, an empty tag, and a tag with an uppercase letter and digit. Expect `Tag checks passed.`. [Worked solution](validate_tag.f90)

## Return a mean with a status

Write a procedure for the mean of an integer array. Return a status for empty input and promote each element to `real64` before summing. The mean of two maximum default integers should equal that integer expressed as a real value within a tolerance. Expect `Mean checks passed.`. [Worked solution](mean_as_real.f90)
