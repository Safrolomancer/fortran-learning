# 12. Pointers

Declare a pointer with `POINTER` and an eligible variable with `TARGET`. The pointer and target must have compatible type, kind, and rank. Pointer assignment `view => value` establishes an alias. Intrinsic assignment `view = 6` writes to the associated target. Array pointers can associate with sections, including strided sections when the pointer has no `CONTIGUOUS` attribute.

Give a pointer a defined association status with `=> null()`, `NULLIFY`, or association with a valid target. `ASSOCIATED(view)` tests whether a pointer with defined status is associated. `ASSOCIATED(view, value)` can check whether it refers to a particular target. `NULLIFY(view)` disassociates that pointer while leaving the target and any other aliases in place.

Keep the target alive while aliases are in use. If a pointer can outlive its target, disassociate or reassign it before the target goes out of scope or loses its storage through deallocation or reallocation. An alias left behind can have undefined association status. Calling `ASSOCIATED` on such a pointer is invalid. With an allocatable target, release storage through the allocatable variable.

Run `./scripts/build_examples.sh 14-pointers` from the repository root. Executables are in `build/examples/lessons/14-pointers/`.

## Expected output

[`association`](association.f90)

```text
Initially associated = F
Associated with value = T
Value through pointer = 12
After NULLIFY = F
Target still holds = 12
```

[`reassignment`](reassignment.f90)

```text
First after assignment = 6
First after reassociation = 6
Second after assignment = 9
```

[`array_view`](array_view.f90)

```text
View = 20 40
Target = 10 21 30 41 50
```

[`shared_target`](shared_target.f90)

```text
Same target = T
First associated = F
Target after second writes = 4
```

[`target_lifetime`](target_lifetime.f90)

```text
Sum through view = 10
View associated = F
Target allocated = F
```

[Practice exercises](../../exercises/14-pointers/)
