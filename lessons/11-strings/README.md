# 09. Strings and Characters

A declaration such as `character :: initial` has length one by default. In `character(len=6) :: word`, the length stays six. Assignment pads shorter values with blanks on the right and truncates longer ones. A whole-variable assignment to `character(len=:), allocatable :: label` allocates or changes storage to match the expression's length.

`LEN` counts all characters, including trailing blanks. `LEN_TRIM` counts characters up to the last nonblank, and `TRIM` returns the text up to that position. The concatenation operator `//` includes every character in both operands. `ADJUSTL` moves leading blanks to the end and `ADJUSTR` moves trailing blanks to the beginning. Both preserve length.

A substring `text(first:last)` uses inclusive, one-based positions. Omitted bounds default to 1 and `LEN(text)`. `INDEX(text, part)` returns the first matching position or zero. `back=.true.` searches from the end. Character comparisons are case sensitive and blank-pad the shorter operand on the right. Use `LLT`, `LLE`, `LGT`, or `LGE` when you need ASCII ordering for ASCII characters.

Run `./scripts/build_examples.sh 11-strings` from the repository root. Executables are in `build/examples/lessons/11-strings/`. Run `./scripts/test_examples.sh` to verify the output below and the exercise cases.

## Expected output

[`fixed_length`](fixed_length.f90)

```text
Initial = A
Padded = [Ada   ]
LEN = 6
LEN_TRIM = 3
Prefix = [Fortra]
```

[`deferred_length`](deferred_length.f90)

```text
Draft length = 5
Final draft length = 11
```

[`concatenation`](concatenation.f90)

```text
Raw = [Ada   Byron ]
Joined = [Ada Byron]
```

[`substrings`](substrings.f90)

```text
First slash = 6
Folder = notes/drafts
Name = intro
Missing dot = 0
```

[`comparison`](comparison.f90)

```text
Left = [Ada   ]
Right = [   Ada]
Equal after shifting = T
Same case = F
Ada precedes Bea in ASCII = T
```

[Practice exercises](../../exercises/11-strings/)
