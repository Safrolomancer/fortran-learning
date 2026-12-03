# 10. Derived Types

Define related components between `type :: name` and `end type name`. Declare variables with `type(name)` and access a component with `object%component`. A component can itself have a derived type, so `person%location%city` follows two component selections.

A structure constructor uses the type name and component values. Positional values follow declaration order. Keyword values can appear in another order, and default-initialized components can be omitted. For an array of records, `tasks(2)%done` selects one component while `tasks%done` selects the scalar component across all records.

Declare a type-bound procedure after `contains` in the type definition. In `reading%finished()`, the object supplies the first dummy argument of the bound function. A module type can declare private components and expose public bindings that read or update those components.

Run `./scripts/build_examples.sh 12-derived-types` from the repository root. Executables are in `build/examples/lessons/12-derived-types/`. The earlier [angle module](../09-modules/angle_math.f90) defines a derived type for use in a separate source file.

## Expected output

[`components`](components.f90)

```text
Title = Read chapter
Pinned before update = F
Pinned after update = T
```

[`constructors`](constructors.f90)

```text
1 draft visible = F
2 review visible = T
```

[`nested_types`](nested_types.f90)

```text
Ada in Dublin
Postcode = D02
```

[`type_arrays`](type_arrays.f90)

```text
Done before review = 1
Updated = Review
Done after review = 2
```

[`type_bound`](type_bound.f90)

```text
Finished with two sections = F
Finished with three sections = T
```

[Practice exercises](../../exercises/12-derived-types/)
