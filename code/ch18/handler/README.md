# A function that nobody called

## Question

A program calls `run` and never calls `allow_erase`. `action` is then a null pointer. What
happens?

## Hint

Which values can `action` have in a program without mistakes at the time of the call?

## Explanation

`action` is `static`, so the compiler sees every place that changes it. There is one. When
`run` is called, `action` is either null or `erase`. A call through a null pointer has no
meaning. So Clang 23.1.8 concludes that it is `erase`, and calls it directly. The variable
disappears, and `allow_erase` becomes empty.

GCC 16.2 loads the pointer and jumps to address 0, and the program crashes.

## Answer

With Clang at `-O2` the program erases everything. With GCC it crashes.
