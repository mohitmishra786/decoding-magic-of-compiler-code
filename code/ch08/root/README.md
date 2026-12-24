# A square root with a side effect

## Question

x86-64 has an instruction for the square root. Why does `root` contain a
comparison and a call of `sqrtf` as well?

## Hint

What does the C library do for the square root of -1, besides returning a value?

## Explanation

The library sets `errno` for a negative argument, and some other part of the
program could read it. The code tests the sign first. Numbers that are not
negative take the instruction, the others take the library.

In a loop, the possible call keeps the code scalar.

`-fno-math-errno` says that nobody reads `errno` after a mathematical function.
The test and the call disappear with GCC 16.2 and Clang 23.1.8, and the results
do not change.

## Answer

To set `errno`. Build with `-fno-math-errno` if your program does not read it.
