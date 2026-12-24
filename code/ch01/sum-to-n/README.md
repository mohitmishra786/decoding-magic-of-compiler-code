# The sum from 1 to n

## Question

A loop adds the numbers from 1 to `n`. Does the machine code contain a loop?

## Hint

Two copies of the numbers, one of them reversed, form a rectangle.

## Explanation

The sum is `n * (n + 1) / 2`. Clang 23.1.8 finds a formula of this kind in its
pass for induction variables, which describes `sum` as a polynomial in the
number of iterations and evaluates it at the end. The loop is then unused and
is deleted. rustc 1.100.1 hands its code to the same optimiser and gets the
same result, even from `(1..=n).sum()`.

GCC 16.2 keeps the loop at `-O2`. On x86-64 it adds two numbers in each round,
on Arm64 one. Go 1.26.12 keeps the loop as it is written.

Clang does not compute `n * (n + 1)`, because that product may be too large
for 32 bits. It multiplies `n - 1` by `n - 2` in a 64-bit register, halves the
product, and adds the rest.

## Answer

It depends on the compiler. The result is the same for every `n` whose sum
fits into an `int`, and that is all the C standard asks for. If the speed
matters with every compiler, write the formula with a 64-bit product.
