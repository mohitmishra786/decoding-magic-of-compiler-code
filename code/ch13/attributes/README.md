# Facts that the source does not show

## Question

`twice` calls a function two times with the same argument. When may the compiler
call it only once? And what becomes of the tail of a vector loop, if you promise
that the number of elements is a multiple of 8?

## Hint

Compare the number of calls in `twice` and `twice_pure`, and the length of
`sum_any` and `sum_of_eights`.

## Explanation

`pure` says that the function has no effect besides its result, and that the result
depends only on the arguments and on memory. Then a second call with nothing in
between must return the same number.

`KNOWN` tells the compiler what is true at this point. With `n % 8 == 0`, no
elements are left after a loop of 4 or 8 at a time. GCC 16.2 drops from 52 lines to
19 on x86-64, and Clang 23.1.8 from 41 to 21.

`cold` says that a call is rare. GCC moves the call and everything around it out of
the loop, into a separate section. Clang 23.1.8 writes the same code with and
without it, since its loop already jumps around the call.

All three are promises. Nothing checks them.

## Answer

When the function is `pure` or `const`, or when the compiler sees its body. The tail
disappears.
