# Two orders of the same loop

## Question

`sum_columns` goes down the columns of a 1024 x 1024 matrix. Compile it with GCC
16.2 at `-O2` and at `-O3`. Why does the step of the pointer change from 4096 to
16 bytes, and why does it stay at 4096 for the sum of floats?

## Hint

Write the order in which each version adds the numbers. For which type does the
order matter?

## Explanation

At `-O3`, GCC 16.2 runs a pass that exchanges two nested loops when the new
order touches fewer lines. The result must stay the same. A sum of `unsigned`
has the same value in any order, so the exchange is allowed, and
`sum_columns` becomes the same code as `sum_rows`.

Each addition of floats is rounded, so another order can give another sum. GCC
keeps the order of the source, and the loop goes on touching a new line with
every number.

Clang 23.1.8 does not exchange the loops at `-O3`. It adds four columns at a
time, which uses 16 bytes of a line and not 4.

In Rust, `Vec<Vec<f32>>` adds a table of pointers. Each step down a column loads
the address of the row first, and the element after that. One flat vector needs
no table, and the address grows by a fixed amount.

## Answer

The compiler repairs the order when it can prove that nobody sees the
difference. For floats, and with Clang, the order in the source is the order in
memory. Put the loop over the columns inside.
