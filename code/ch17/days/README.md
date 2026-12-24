# The days of a month

## Question

The `switch` has six cases and three results. How many comparisons and how many jumps
does the compiled function need?

## Hint

Put the results for the months 2 to 11 into a small array. Or put a 1 for each month with
30 days into the bits of one number.

## Explanation

Clang 23.1.8 and rustc 1.100.1 make the array. One comparison finds the months outside of
it, and one load gives the result.

GCC 16.2 makes the number. It shifts a 1 to the place of the month and tests it against
the constant 2640, whose bits 4, 6, 9 and 11 are set. February gets a test of its own.

Go 1.26.12 compares the month with one case after the other.

`is_space` works in the same way. Six comparisons become one or two.

## Answer

One comparison and one jump with Clang. GCC needs three tests.
