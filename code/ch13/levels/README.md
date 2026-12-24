# One loop at four levels

## Question

`add_to` adds `n` numbers and `add_1024` always 1,024. At which level does GCC use
vector instructions for each? What does `-O3` do with the test inside `by_flag`?

## Hint

Compare `add_to_O2` for x86-64 and Arm64. For `by_flag`, count the loops in the
listing, and look for the test of the fourth argument.

## Explanation

GCC 16.2 vectorises at `-O2` only when it expects the vector code to pay at once.
For `add_1024` that is certain on both machines. For `add_to` it decides for x86-64
and against Arm64. At `-O3` it compares the costs at run time and vectorises both.

At `-Os` the loop stays scalar and has 13 lines on x86-64, against 47 at `-O3`.

The value of `subtract` does not change during the loop. At `-O2`, GCC computes
the sum and the difference in every round and selects one of them. At `-O3` both
compilers test it once and enter one of two loops. This is called loop unswitching.

Clang 23.1.8 vectorises `add_to` at `-O2` and writes the same code at `-O3`.

## Answer

`add_1024` at `-O2`. `add_to` at `-O2` on x86-64, and at `-O3` on Arm64. `-O3` moves
the test out of the loop and writes the loop twice.
