# The inner loop of a matrix product

## Question

`multiply_dot` and `multiply_rows` do the same multiplications and additions.
Which of the two walks down a column in its inner loop? What does that cost?

## Hint

Look at the inner loop only. For each array, ask how far the address moves in
one round: 0, 4 or 2048 bytes.

## Explanation

In `multiply_dot` the inner loop runs over `k`. `a[i][k]` moves by 4 bytes,
`b[k][j]` by a whole row of 2048 bytes, and each round touches a new line of
`b`. The sum is a chain as well, since each addition waits for the last.

In `multiply_rows` the inner loop runs over `j`. `a[i][k]` stays where it is,
`b[k][j]` and `c[i][j]` move by 4 bytes. The additions go to 512 different sums
and do not wait for each other.

At `-O3 -march=x86-64-v3`, GCC 16.2 vectorises both. For `multiply_dot` it
computes eight results at once, so each lane keeps the original order of its
additions. The inner loop still goes down the columns of `b`.

`multiply_tiled` works on 64 rows of `b` at a time. That helps when `b` does not
fit into the cache. For 512 x 512 floats, which is 1 MiB, it made no difference
on a Xeon 6975P-C.

## Answer

`multiply_dot` does. On the Xeon 6975P-C without vectors, a step takes 0.79 ns
against 0.20 ns, and with all of `-O3` 0.28 ns against 0.08 ns. The numbers are
in `results/ch06/xeon-6975p-c/multiply.txt`.
