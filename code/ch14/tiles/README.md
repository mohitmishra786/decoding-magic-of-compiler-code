# A matrix product with Polly

## Question

Compile `multiply` with `-O3`, and then with `-O3 -mllvm -polly`. How many loops
does Polly make of the three, and in which order do they walk through `b`?

## Hint

Ask Polly for its loops with `-mllvm -polly-print-ast`.

## Explanation

Clang 23.1.8 at `-O3` keeps the order of the three loops and writes four rounds of
the inner one at a time. `k` moves down a column of `b`, so each step goes to
another line of the cache.

Polly describes the rounds as points in a cube, and each use of an earlier value as
an arrow between two points. It cuts the cube into blocks of 32 by 32 by 32. Every
element of `c` still gets its products in the order of `k`, so the sums are the same
to the last bit.

The test compares the result with a product that is computed in another loop order.
Its inputs are small whole numbers, so no sum is rounded.

## Answer

Polly makes six loops. The outer three walk over blocks, and the inner three stay
in one block, so 32 rows of `b` are used again and again before the next ones come.
The program is 4 to 31 times faster on the processors in `results/ch14/`.
