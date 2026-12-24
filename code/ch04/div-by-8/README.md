# Division by a power of two

## Question

`x / 8` is a shift right by three. Is that true for signed and for unsigned
`x`?

## Hint

Compute -9 / 8 in C. Then shift -9 right by three.

## Explanation

C rounds a quotient towards zero, so -9 / 8 is -1. An arithmetic shift rounds
down and gives -2. The compiler adds 7 to a negative `x` before the shift,
which moves the result up to the next multiple. GCC 16.2 and Clang 23.1.8 do
this with `lea`, `test` and `cmovns` on x86-64, and with `add`, `cmp` and
`csel` on Arm64.

An unsigned number is never negative, so `udiv8` is one `shr`.

`div8_known_positive` tells the compiler that `x` is not negative. The
correction disappears.

The remainder has the same trap. `x % 2` is -1 for a negative odd `x`, so
`odd_by_one` is wrong for it, and the compiler has to reproduce that wrong
answer. `odd_by_zero` is right and shorter: the lowest bit decides.

## Answer

Unsigned division by 8 is one shift. Signed division needs a correction of
three more instructions. To remove it, use an unsigned type for values that
cannot be negative, or let the compiler see a check that proves it.
