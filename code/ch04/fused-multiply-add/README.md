# One rounding or two

## Question

Does `3 * x * x + 2 * x + 1` use the fused multiply-add instruction of the
processor?

## Hint

The answer depends on the language, and in C also on the `-std` option.

## Explanation

A fused multiply-add computes `a * b + c` and rounds once. A separate
multiplication and addition round twice, so the last bit can differ.

| Compiler and options | Fused |
|---|---|
| GCC 16.2, `-std=c17` | no |
| GCC 16.2, `-std=gnu17`, the default family | yes |
| Clang 23.1.8, `-std=c17` and `-std=gnu17` | yes |
| rustc 1.100.1 | no, only with `mul_add` |
| Go 1.26.12, Arm64 and `GOAMD64=v3` | yes, unless `float32()` is written around the product |

C permits fusing inside one expression (C17, 6.5 paragraph 8) and leaves the
default to the implementation. The Go specification permits it as well and
says that an explicit conversion prevents it. Rust promises the separate
roundings.

## Answer

On x86-64 it needs a target that has the instruction, such as
`-march=x86-64-v3`. Then the language and the options decide. Write `fmaf` in
C or `mul_add` in Rust when one rounding is what you want.
