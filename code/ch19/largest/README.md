# The largest number

## Question

The largest of four numbers does not depend on the order in which you compare them. Why do
the compilers not use vector instructions for this loop?

## Hint

What is the result if one of the numbers is NaN? And if there are 0.0 and -0.0?

## Explanation

A comparison with NaN is false. A NaN in the middle is skipped, and a NaN at the start
stays. So the order matters if there is one. 0.0 and -0.0 are equal, and the loop keeps the
first of them.

`-ffinite-math-only` removes the first reason and `-fno-signed-zeros` the second. With both
of them GCC 16.2 and Clang 23.1.8 vectorise the loop at `-O3`. One alone is not enough.

## Answer

Because of NaN and of the two zeros.
