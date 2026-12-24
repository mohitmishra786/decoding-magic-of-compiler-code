# A number that is not there

## Question

A missing measurement is stored as NaN, "not a number". What does `is_missing` return for
it if the file is compiled with `-ffinite-math-only`?

## Hint

The option says that no argument and no result is ever NaN.

## Explanation

Then the question whether `x` is NaN has the answer 0, for every `x`. Both compilers
return 0 without a comparison. `x != x`, the old way to ask, becomes 0 as well.

`mean_present` loses its test with it. The NaN goes into the sum, and a sum with a NaN in
it is NaN.

## Answer

0, although the number is missing.
