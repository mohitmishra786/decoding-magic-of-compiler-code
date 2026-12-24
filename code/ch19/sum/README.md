# A sum that corrects itself

## Question

`sum_kahan` keeps the part that each addition loses, and gives it back in the next round.
What is `lost` if you treat the numbers like the ones in a mathematics book?

## Hint

Put `bigger = sum + next` into `(bigger - sum) - next` and simplify.

## Explanation

On paper `lost` is always 0. In a `float` it is what the rounding took away. A compiler
with `-fassociative-math` may use the rules of the mathematics book. GCC 16.2 and Clang
23.1.8 then find the 0 and remove the correction. What is left is the simple sum.

By default neither compiler does this, and rustc 1.100.1 and Go 1.26.12 have no option for
it. In Rust, `algebraic_add` gives the permission for one operation at a time.

## Answer

0. That is why the algorithm disappears.
