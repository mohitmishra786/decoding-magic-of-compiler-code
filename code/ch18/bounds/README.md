# One round too many

## Question

The loop runs from 0 to 4, and the array has four elements. What does the compiled
function return for a code that is not in the array?

## Hint

When does a program without mistakes leave this loop?

## Explanation

If no element fits, the loop reads `codes[4]`, which does not exist. A program without
mistakes never does that. So it always finds the code earlier and returns 1. GCC 16.2
draws this conclusion, drops the loop and returns 1 every time.

Clang 23.1.8 reads the four bytes behind the array and compares them.

Rust tests the index. The function stops with a panic when it reaches 4.

## Answer

With GCC 1, whatever the code is.
