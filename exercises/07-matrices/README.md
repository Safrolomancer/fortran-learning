# Matrices exercises

**Objectives** Construct rank-two arrays in column order, check shape compatibility, and verify identities involving `matmul` and `transpose`.

## Rectangular products

Let A have rows `[1, 2, 3]` and `[4, 5, 6]`. Let B have rows `[1, 0]`, `[0, 1]`, and `[1, 1]`. Write their `reshape` constructors column by column. Compute AB by hand, with a loop, and with `matmul`. Expect rows `[4, 5]` and `[10, 11]`. Pass A twice to the manual routine and explain why it returns an unallocated result.

## Identity and transpose

Construct identity matrices with sizes 2 and 3. Check that multiplication by the appropriate identity on each side preserves A. Compute the shape and entries of its transpose. Verify `transpose(matmul(A, B)) == matmul(transpose(B), transpose(A))` with `all`. [Matrix example](../../lessons/07-matrices/matrix_operations.f90)

## Reference solution

Build from the repository root with `./scripts/build_examples.sh 07-matrices`. Run `./build/examples/exercises/07-matrices/identity_transpose` to check the [identity and transpose solution](identity_transpose.f90).

```text
Left identity: T
Right identity: T
Transpose shape: 3 2
1 4
2 5
3 6
Transpose of product: T
```
