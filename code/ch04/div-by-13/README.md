# Division by a constant

## Question

What does the compiler emit for `x / 13`, and what for `x / d` when `d`
arrives as an argument?

## Hint

Compute 2^34 / 13 and round it up.

## Explanation

The result is 1321528399. Multiplying `x` by it and shifting the 64-bit
product right by 34 gives the quotient for every `x` from 0 to 2^31 - 1. The
constant is too large by 3/13, which makes the scaled product too large by
less than one step between quotients, so the error never reaches the next
integer. For a negative `x` the shift rounds down where C rounds towards
zero, so one is added.

`div13_by_hand` writes the same steps in C, and both compilers turn it into
nearly the same code as `x / 13`.

With an unknown divisor there is no constant to prepare. GCC 16.2 and Clang
23.1.8 emit `cdq` and `idiv` on x86-64, and `sdiv` on Arm64. Rust and Go give
a result to two cases that C leaves undefined, a divisor of 0 and
`INT_MIN / -1`, so their compilers test for them before the division. On
Arm64 Go leaves out the second test, because `sdiv` already returns the
wrapped result that Go wants.

`x % 13` is `x - x / 13 * 13`. GCC 16.2 uses the multiplication for it on
x86-64 and `sdiv` on Arm64, although it multiplies for `x / 13` on both.

## Answer

A known divisor becomes a multiplication and shifts. An unknown divisor
keeps the division instruction. To get the better version, make the divisor
a constant that the compiler can see: a literal, an `enum`, a `static const`
variable, or a branch such as `if (d == 13)` for a common value.
