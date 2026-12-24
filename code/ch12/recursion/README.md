# Recursion that becomes a loop

## Question

Which of these functions still call themselves in the machine code?

## Hint

Count the recursive calls in the source, and look at what is left to do after
each.

## Explanation

`factorial_tail` ends with its call, so the call can be a jump to the start.
`factorial` still has to multiply. The products may be taken in any order, so GCC
16.2 and Clang 23.1.8 carry the product along and need no call either.

`fibonacci` has two calls. The second is followed by an addition only, and becomes
a loop. The first stays a call. GCC then copies the function into itself, which
makes it longer and about twice as fast, and the number of steps still grows
exponentially.

`fibonacci_loop` keeps two numbers. No compiler finds this version by itself.

## Answer

Only `fibonacci` and its Rust version. Both forms of the factorial are loops.
