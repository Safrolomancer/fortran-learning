# 18. Debugging and Testing

A syntax error prevents compilation. A runtime error occurs during execution, such as a bounds violation. A logical error can produce successful execution and wrong output. An uninitialized variable has no defined value. A compiler warning can reveal a particular read before assignment, but compiler checks cannot detect every undefined use. Initialise variables on every path before reading them and validate input status and range separately.

An assertion checks an invariant or an expected result and terminates with a diagnostic when it fails. Fortran has no built-in `assert` statement. The unit test defines a small assertion procedure. Unit tests isolate the parser. The integration test writes a temporary record, reads it back and passes it to the parser. The regression test protects against accepting an empty token or treating the valid prefix of `onward` as `on`. The exercises include a logical-error test for integer truncation.

| GNU Fortran flag | Purpose |
| --- | --- |
| `-g` | Include debug symbols for source-level inspection |
| `-O0` | Minimize optimisation, making execution easier to follow |
| `-Wall -Wextra` | Enable groups of compiler warnings |
| `-Wconversion` | Warn about conversions likely to change a value, such as assigning a real to an integer |
| `-fcheck=all` | Enable runtime checks including array bounds |
| `-fbacktrace` | Request a stack trace from the runtime on serious errors or signals |
| `-ffpe-trap=invalid,zero,overflow` | Trap invalid operations, floating-point division by zero, and overflow where supported |

Run `./scripts/build_examples.sh 20-debugging-and-testing` and `./scripts/test_examples.sh` for the working examples. Run `./scripts/test_diagnostics.sh` separately to verify expected diagnostics. The latter uses all flags in the table and keeps intentionally faulty sources outside normal builds. To see the conversion warning interactively, compile a statement such as `integer_value = 1.5` with `-Wconversion`. Use `int(1.5)` only when truncation is intentional.

## Debug a bounds failure with LLDB

From the repository root, build the intentionally faulty program and provide an out-of-range index in a file.

```sh
mkdir -p build
gfortran -g -O0 -Wall -Wextra -Wconversion -fcheck=all -fbacktrace \
    -ffpe-trap=invalid,zero,overflow \
    lessons/20-debugging-and-testing/failures/bounds_error.f90 -o build/bounds_error
printf '4\n' > build/index.txt
lldb build/bounds_error
```

In LLDB, set a breakpoint on the line that prints `values(index)`, launch with the fixture, and inspect the frame. Use `continue` to see the GNU Fortran bounds diagnostic. Apple LLDB can stop at the source line and show a backtrace. Its lack of a Fortran language plugin can prevent `frame variable index` from finding the local variable. Use the other commands if that inspection fails. [LLDB command tutorial](https://lldb.llvm.org/use/tutorial.html)

```text
breakpoint set --file bounds_error.f90 --line 8
process launch --stdin build/index.txt
frame variable index
bt
continue
```

## Expected output

| Example | Expected result |
| --- | --- |
| [Validated switch](validated_switch.f90) | `Active = T` for `on`, `Active = F` for `off`, and `Expected on or off.` with status 2 for `maybe`; extra or missing arguments produce a usage error with status 1 |
| [Unit test](unit_checks.f90) | `Switch unit checks passed.` |
| [Integration test](integration_checks.f90) | `File and parser work together.` |
| [Regression test](regression_checks.f90) | `Empty and partial tokens rejected.` |
| [Syntax error](failures/syntax_error.f90) | Compiler rejects the missing closing parenthesis |
| [Uninitialized value](failures/uninitialized_value.f90) | GNU Fortran emits a warning. Compile it without running it. |
| [Bounds error](failures/bounds_error.f90) | Input `4` produces a bounds diagnostic and a nonzero exit status |
| [Floating-point exception](failures/floating_exception.f90) | Input `0` traps division by zero when built with the trap flags. The runtime can report `SIGILL` on Apple Silicon. |

[Practice exercises](../../exercises/20-debugging-and-testing/)
