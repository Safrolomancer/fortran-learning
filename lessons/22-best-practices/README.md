# 20. Fortran Best Practices

Use descriptive snake_case names and consistent indentation. Declare every variable explicitly. `implicit none (type, external)` also requires a declaration for external procedures with implicit interfaces. Use module procedures and selective `use ..., only:` imports so the compiler can check calls. Give each module one purpose and make its API small with a default `private` and an explicit `public` list.

Give each procedure a clear contract. Specify `intent(in)`, `intent(out)`, or `intent(inout)` for data arguments. Use a function for one logical result and use a subroutine when returning multiple outputs or explicitly updating a caller's data. In procedures with no observable side effects beyond their arguments, use `pure` where appropriate. Leave allocatable temporaries to automatic scope cleanup and use `move_alloc` for ownership transfers.

Choose named kinds and give real literals the corresponding suffix. Convert before dangerous integer operations if the calculation belongs in a real kind. Use a tolerance scaled for the precision and magnitude when comparing rounded quantities. Use standard input and output units from `iso_fortran_env` and keep compiler-specific assumptions in the build documentation. For recoverable errors, return a status and only use the payload when that status permits it. Put diagnostics and process exit decisions at the application boundary.

Keep comments focused on contracts, assumptions, and reasons a decision matters. Document valid inputs and observable results and include focused tests for normal and boundary cases. A small public interface lets implementation details change independently of callers. Follow the examples by testing in both debug and release builds.

## Practice comparisons

| Poor practice | Improved implementation |
| --- | --- |
| Omit declarations and let a mistyped name create an implicit variable | Declare names with `implicit none` and use consistent, descriptive names |
| Expose every helper and variable by default | Mark the module `private` and publish `display_label` explicitly |
| Let a procedure rely on hidden state | Pass required values as `intent(in)` and return a named result |
| Read an unallocated buffer or assume a result has elements | Use an allocatable result with a defined size, including zero |
| Set a `real64` value using a default-kind `0.1` literal and compare rounded values with `==` | Use `0.1_real64` and an appropriate tolerance |
| Index an array before validating its size | Return a status that tells the caller whether an item exists |
| Assume processor-specific unit numbers | Import `output_unit` and `error_unit` |

Build with `./scripts/build_examples.sh 22-best-practices`. Run `./scripts/test_examples.sh` and `./scripts/test_examples.sh --release` from the root.

## Expected output

| Example | Lines in order |
| --- | --- |
| [Module API](module_api.f90) | `Item 12` |
| [Procedure contract](procedure_contract.f90) | `Positive count = 2` |
| [Owned buffer](owned_buffer.f90) | `Selected = 2 4`, `Empty result size = 0` |
| [Named precision](precision_contract.f90) | `Within tolerance = T` |
| [Checked lookup](checked_lookup.f90) | `Last value = 7`, `No value available.` |
| [Portable output](portable_output.f90) | `Message written to standard output.` |

[Practice exercises](../../exercises/22-best-practices/)
