# 16. Advanced Modern Fortran

| Standard | Features used here |
| --- | --- |
| Fortran 90 | `recursive`, assumed-shape dummies such as `values(:)`, and `optional` with `present` |
| Fortran 95 | `pure` and `elemental` procedures |
| Fortran 2003 | `associate`, `select type`, `move_alloc`, `iso_fortran_env`, `iso_c_binding`, IEEE intrinsic modules, and parameterized derived types |
| Fortran 2008 | `block`, submodules, and named storage-size kinds such as `real64` and `int64` in `iso_fortran_env` |
| Fortran 2018 | Assumed-rank dummies `values(..)` and `select rank`. The standard made procedures recursive by default unless declared `non_recursive`. The example spells out `recursive` for clarity and older compilers. |

A pure function avoids side effects such as external I/O or modifying its inputs. A pure subroutine can update its explicit `intent(out)` and `intent(inout)` arguments. An elemental procedure takes scalar dummies and applies the same operation element by element for conformable array arguments. A recursive function needs a terminating case and can use a separate `result` name to distinguish the returned value from the recursive call.

`block` provides a local declaration scope. `associate (alias => target)` gives a selector a local name and can expose a section for modification when the selector is a definable variable. Assumed-shape arguments take their extents from the caller and require an explicit interface. Check `present` before using an optional dummy whose actual argument can be omitted. `select rank` exposes the rank within a matching block and `select type` specializes the dynamic type of a polymorphic value. The latter is revisited in the [type selection exercise](../../exercises/18-advanced-modern-fortran/).

`move_alloc` transfers an allocation and leaves the source unallocated. The destination's previous allocation is released. Named kinds in `iso_fortran_env` describe Fortran storage sizes. Use `iso_c_binding` kinds for C signatures, `bind(c, name=...)` for the C symbol, and `value` for a C scalar passed by value. The C library example declares `int abs(int)` and uses the system C library through the usual GNU link step.

A submodule implements a separate module procedure specified in its parent. Build the parent first, then the submodule and the driver. IEEE classification checks recognize special values without dividing by zero. Query support before constructing a quiet NaN. A parameterized derived type can use a `kind` parameter to select component precision or a `len` parameter to set an extent. The example uses a kind parameter. GNU Fortran support varies across releases and across PDT cases, especially when combining length parameters, allocation, or assignment. Compile this example on your target compiler before relying on broader PDT support. The test target uses GNU Fortran and IEEE `real64`. [WG5 Fortran 2018 changes](https://wg5-fortran.org/N2151-N2200/ISO-IECJTC1-SC22-WG5_N2161_The_New_Features_of_Fortran_2018.pdf) · [GNU Fortran 2018 support](https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gfortran/Fortran-2018-status.html)

Build with `./scripts/build_examples.sh 18-advanced-modern-fortran`.

## Expected output

| Example | Lines in order |
| --- | --- |
| [Procedure attributes](elemental_transform.f90) | `Scalar = 9`, `Array = 1 4 9`, `Recursive sum = 15` |
| [Local names](local_names.f90) | `Values = 2 7 9` |
| [Optional argument](optional_offset.f90) | `Default total = 4`, `Adjusted total = 9` |
| [Rank selection](rank_selection.f90) | `Scalar = 4`, `Vector total = 15`, `Other rank = 2` |
| [C interoperability](c_interop.f90) | `C abs = 7` |
| [IEEE values](ieee_values.f90) | `Ordinary value finite = T`, `Missing value is NaN = T` on a target with IEEE NaN support |
| [Parameterized type](parameterized_type.f90) | `Higher decimal precision = T` |
| [Submodule](submodule_report.f90) | `Doubled = 12` |

[Practice exercises](../../exercises/18-advanced-modern-fortran/)
