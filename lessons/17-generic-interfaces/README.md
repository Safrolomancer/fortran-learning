# 15. Generic Interfaces

Use `interface name` to group specific procedures under one generic name. Inside a module, `module procedure` lists existing module procedures. The compiler resolves each generic reference to a specific interface at compile time. The specifics must be distinguishable by their dummy arguments, for example by type, kind, or rank. Changing only a function's result type leaves the call ambiguous.

An `interface operator(+)` can extend an intrinsic operator to derived types. A named operator such as `.join.` also works. A binary operator is a function with two input operands. An `interface assignment(=)` declares a two-argument subroutine with an `intent(out)` or `intent(inout)` left argument and an `intent(in)` right argument. Use familiar operations with predictable meanings.

An `abstract interface` describes a procedure signature. Declare a procedure dummy with `procedure(signature) :: callback`. Add `pointer` and initialize with `=> null()` for a variable that can be associated with compatible procedures during execution. Check association before invocation if the pointer may be null.

Module and internal procedures provide explicit interfaces automatically. For an external procedure, use an interface body that matches its definition when an explicit interface is required, such as for an assumed-shape argument. An `external` attribute and return type alone leave the interface implicit and limit checking of arguments. GNU Fortran can flag these calls with `-Wimplicit-interface`. Prefer placing new procedures in modules.

Generic resolution uses information known at the call site. A polymorphic type-bound call can choose an overriding implementation using the passed object's dynamic type at runtime. Both can occur in one call when the compiler first selects a specific generic binding and the object then determines which implementation runs. [Module 14](../16-object-oriented-programming/)

Build with `./scripts/build_examples.sh 17-generic-interfaces` from the root.

## Expected output

| Example | Lines in order |
| --- | --- |
| [Overloaded name](overloaded_name.f90) | `Integer = 5`, `Real = 4.5` |
| [Defined operator](defined_operator.f90) | `Pair = 4 7` |
| [Defined assignment](defined_assignment.f90) | `One = T`, `Zero = F` |
| [Procedure argument](callback.f90) | `Transformed twice = 5` |
| [Procedure pointer](procedure_selection.f90) | `Initially associated = F`, `Increment = 5`, `Double = 8` |
| [External interfaces](external_interfaces.f90) | `Explicit = 10`, `Implicit = 10` |

[Practice exercises](../../exercises/17-generic-interfaces/)
