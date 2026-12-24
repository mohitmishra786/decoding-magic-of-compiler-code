# Fewer instructions, more time

## Question

Two functions evaluate the same polynomial. One uses 14 operations, the other
16. Which one is faster?

## Hint

Write down which operations have to wait for which results.

## Explanation

Horner's form, `(c7 * x + c6) * x + ...`, needs 7 multiplications and 7
additions. Each operation uses the result of the one before, so the 14
operations run one after the other.

Estrin's form computes `x * x` and `x^4` first and combines pairs of terms. It
needs 9 multiplications and 7 additions, but no chain is longer than 6
operations. A processor that can start several operations at once finishes it
earlier.

When many independent values of `x` are evaluated, the processor overlaps the
evaluations. Then the number of operations counts again, and the difference
between the two forms becomes small or changes sign.

The compiler does not turn one form into the other. The two round
differently, and GCC 16.2 and Clang 23.1.8 keep the order of the source unless
an option such as `-ffast-math` permits a change.

## Answer

Estrin's form, when each result is needed for the next evaluation. The number
of instructions says little. Look at the longest chain of operations, and time
the code the way your program uses it.
