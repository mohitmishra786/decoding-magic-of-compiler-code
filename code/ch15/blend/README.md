# A small function in a loop

## Question

`blend` takes five instructions. What does the loop in `row` look like, and what
does the loop in `row_apart` look like, where the call has to stay?

## Hint

A call is one element at a time. Count how many elements a round of `row` handles.

## Explanation

In `row_apart` each round loads two numbers, calls and stores one number. GCC 16.2
and Clang 23.1.8 cannot do more, because the function takes one pair.

In `row` the body of `blend` is part of the loop, and the loop becomes vector code
with four elements per round.

Look at the registers around the call. Clang saves five registers on the stack at
the start of `row_apart`, because a function may change all the others.

## Answer

`row` has `paddd` on x86-64 and `mla` or `shl` with four lanes on Arm64. `row_apart`
has a `call` or a `bl` in its loop.
