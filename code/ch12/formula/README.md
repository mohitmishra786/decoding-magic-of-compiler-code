# A loop that becomes a formula

## Question

Clang 23.1.8 compiles one of these loops to code without a loop. Which one, and
why not the other?

## Hint

By how much does the result change in each round?

## Explanation

In `sum_of_squares` the sum grows by `i * i`. The change is a polynomial in the
counter, so the sum is a polynomial too, of degree 3. Clang computes its value for
`n` directly. GCC 16.2 keeps the loop.

In `multiples` the change is 0 or 1 and depends on a remainder. Clang has no rule
for that, and both compilers divide in each round. `multiples_divide` needs one
division, and whoever wrote it knew what a multiple is.

## Answer

`sum_of_squares`. The compiler knows sums of polynomials and nothing about
multiples.
