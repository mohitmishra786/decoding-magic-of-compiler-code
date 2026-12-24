# Division of floats

## Question

A multiplication is faster than a division. Which of `x / 4.0f` and
`x / 3.0f` can become one?

## Hint

Write 1/4 and 1/3 in binary.

## Explanation

1/4 is a power of two, and a `float` holds it exactly. `x / 4.0f` and
`x * 0.25f` round the same exact value, so they are equal for every `x`, and
GCC 16.2 and Clang 23.1.8 emit the multiplication.

1/3 has no finite binary form. `x * (1.0f / 3.0f)` rounds twice, and for the
whole numbers up to one million it differs from `x / 3.0f` in 333332 cases.
Both compilers keep the division.

`-freciprocal-math` permits the change. Both then multiply by the `float`
next to 1/3, whose bits are 0x3eaaaaab.

## Answer

Only the division by 4. The compiler keeps every bit of the result unless
you say that you do not need it. To get a multiplication for 1/3, write it in
the source, or compile that one file with `-freciprocal-math`.
