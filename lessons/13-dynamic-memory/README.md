# 11. Dynamic Memory Allocation

Give an `allocatable` variable deferred shape with colons, such as `integer, allocatable :: values(:)`. Its rank is fixed and its bounds are set by `allocate(values(n))`. Scalars can also be allocatable. Use `ALLOCATED` to check the status before accessing a variable or passing it to `DEALLOCATE`. Allocation alone leaves elements undefined. Use `SOURCE=` or assign values before reading them. A zero-sized array can still be allocated.

Intrinsic assignment to a whole allocatable array automatically allocates it or reallocates it when the shape changes. Assignment to an array section such as `values(:)` keeps the allocation and requires conformable shapes. A local allocatable without `SAVE` is deallocated on return from its procedure. An allocated actual argument is also deallocated on entry when passed to an allocatable `INTENT(OUT)` dummy.

`call move_alloc(from, to)` deallocates any previous storage in `to` and transfers the allocation. It leaves `from` unallocated. The elements stay in the same allocation.

Run `./scripts/build_examples.sh 13-dynamic-memory` from the repository root. Executables are in `build/examples/lessons/13-dynamic-memory/`. The earlier [array sections example](../05-arrays/array_sections.f90) uses explicit allocation in a larger program.

## Expected output

[`allocation_status`](allocation_status.f90)

```text
Initially allocated = F
After ALLOCATE = T
Ticket = 42
After DEALLOCATE = F
```

[`runtime_array`](runtime_array.f90), with `4` on standard input

```text
Size = 4
Sum = 10
```

With `0`, both results are zero. With `-1` or `11`, the program exits with `Length must be from 0 to 10.`. A malformed integer produces `Expected an integer length.`.

[`reallocation`](reallocation.f90)

```text
Original size = 2
New size = 3
Values = 2 4 6
```

[`local_lifetime`](local_lifetime.f90)

```text
Allocated on entry = F
Buffer size = 2
Allocated on entry = F
Buffer size = 3
```

[`transfer_allocation`](transfer_allocation.f90)

```text
Pending allocated = F
Current allocated = T
Current values = 10 20 30
```

[Practice exercises](../../exercises/13-dynamic-memory/)
