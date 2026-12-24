# Array of structs, struct of arrays

## Question

Both functions move particles along `x`. How many bytes does each of them load
per particle, and why is the second faster even when everything is in the cache?

## Hint

Count the instructions in the loops of GCC 16.2 for x86-64-v3 that use `ymm`
registers.

## Explanation

A particle has 32 bytes, and the loop uses `x` and `vx`, which are 8 of them. The
array of structs loads and writes back whole lines. The arrays hold nothing but
the values that the loop needs.

In the cache the difference is the code. Eight values of `x` lie side by side in
the array, so one load fetches them. In the structs they lie 32 bytes apart. GCC
16.2 and Clang 23.1.8 collect them with shuffles on x86-64. On Arm64, GCC keeps a
scalar loop.

GCC tests for overlap in `move_arrays` in spite of the local `restrict`
pointers. Chapter 10 explains it.

## Answer

32 bytes against 8. The arrays need no shuffles, and the measured loop runs 2.03
instructions per particle against 9.78.
