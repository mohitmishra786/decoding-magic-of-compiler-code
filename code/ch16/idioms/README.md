# Loops that become a call

## Question

`clear`, `minus_ones` and `ones` differ in one number. Which of them turn into a call
to `memset`?

## Hint

`memset` gets one byte and repeats it. Write 0, -1 and 1 as four bytes each.

## Explanation

An `int` of 0 is four bytes 00, and -1 is four bytes FF. A single repeated byte gives
both. The bytes of 1 are 01 00 00 00, so `memset` cannot write it, and the compilers
make a vector loop.

`copy` becomes `memcpy` because of `restrict`. `move_down` reads what it has not
written yet, which `memmove` allows and `memcpy` does not. `length` becomes `strlen`.

Go 1.26.12 has one such rule, for `for i := range a` with a zero. The loop with a
counter does the same work and stays a loop.

## Answer

The first two.
