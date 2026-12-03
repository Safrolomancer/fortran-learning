# 14. Object-Oriented Programming

A binding declared after a type's `contains` associates a procedure with the type. The call `item%add_page()` supplies the passed-object argument. A module type can declare components and bindings `public` or `private` independently. This lets a public procedure enforce rules for a private component while a public field remains directly accessible.

`type, extends(parent) :: child` inherits the parent's components and bindings. The parent component is available as `item%parent`. A `type(parent)` variable has the declared type. A `class(parent)` dummy can receive a parent object or an extension. An overriding binding uses the inherited name and a compatible interface, with the passed-object dummy declared as the extension type. A call through `class(parent)` selects the implementation using the object's dynamic type.

An `abstract` type can define `procedure(interface_name), deferred` bindings. A concrete extension implements each deferred binding it inherits. `select type` specializes a polymorphic selector for a block. `type is` matches exactly, `class is` also matches extensions, and `class default` handles remaining cases. Prefer a binding when each extension can provide its own behavior.

A `final` procedure runs at defined lifetime events, such as deallocating a finalizable object or leaving a block containing a local unsaved object. Its dummy has the concrete declared type. Plan cleanup around those events because program termination does not finalize main-program variables. A finalizer can observe allocatable components before automatic cleanup. Composition stores another type as a component and suits a has-a relationship. Extension suits an is-a relationship in which callers can use a common interface.

Run `./scripts/build_examples.sh 16-object-oriented-programming` from the root. Executables are in `build/examples/lessons/16-object-oriented-programming/`.

## Expected output

| Example | Lines in order |
| --- | --- |
| [Encapsulation](encapsulation.f90) | `Title = Fortran`, `Pages = 1` |
| [Extension](extension.f90) | `Inherited number = 7`, `Owner = Ada` |
| [Overriding](overriding.f90) | `Message`, `Reminder` |
| [Deferred binding](deferred_binding.f90) | `Result = 13` |
| [Type selection](select_message.f90) | `Tag = draft`, `Record = 2` |
| [Finalization](finalization.f90) | `Session in use`, `Finalizing session 7`, `After block` |
| [Composition](composition.f90) | `Folder label = Notes`, `Items = 2` |

[Practice exercises](../../exercises/16-object-oriented-programming/)
