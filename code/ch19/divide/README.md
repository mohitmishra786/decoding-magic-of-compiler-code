# Multiplying by the reciprocal

## Question

A division takes several times as long as a multiplication. May the compiler replace
`x / 3.0` by `x * (1 / 3.0)`? And `x / 4.0` by `x * 0.25`?

## Hint

Which of the two reciprocals can a `double` hold exactly?

## Explanation

0.25 is exact, and both compilers use it without any option. A third is not. The constant
is rounded, and then the product is rounded again. For some `x` the last digit differs.

`-freciprocal-math` allows it all the same. Clang 23.1.8 then also moves the reciprocal of
`by` out of the loop in `scale`. GCC 16.2 does that only with
`-funsafe-math-optimizations`, and the four options that this one turns on are not enough.

## Answer

The second one always, the first one only with permission.
