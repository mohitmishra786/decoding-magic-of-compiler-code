# Four searches

## Question

All four functions return the same index. Which of them contain a jump that
depends on the data, and which become vector code?

## Hint

Look for the compare of an array element, and see what uses its result: a jump,
or an instruction that selects.

## Explanation

`linear_count` has no exit. GCC 16.2 and Clang 23.1.8 compare 4 or 8 elements at
once and subtract the results, which are -1 or 0. `linear_exit` may stop at any
element. GCC vectorises it with a careful start, so that no load goes past the
array.

`binary_branch` with GCC jumps on each comparison. For random targets half of the
jumps are mispredicted. `binary_steps` multiplies by the result of the
comparison, and GCC uses `cmov` on x86-64 and `csel` on Arm64.

Clang on Arm64 does the opposite. It selects in `binary_branch` and jumps in
`binary_steps`. The source does not decide this alone.

`search_rs` uses `partition_point`, and rustc 1.100.1 writes a loop with `cmovl`.

## Answer

With GCC, `linear_exit` and `binary_branch` jump on the data. Both linear searches
become vector code. With Clang on Arm64 the two binary searches change places.
