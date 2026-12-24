# Adding zero

## Question

Is there a `double` that changes when you add 0?

## Hint

There are two zeros. `printf("%g", -1.0 * 0)` prints one of them.

## Explanation

-0.0 + 0.0 is 0.0. Every other number stays as it is. Programs use this to get rid of a
minus sign in front of a zero before they print it.

So a compiler has to keep the addition. With `-fno-signed-zeros` it may ignore the sign of
a zero, and both compilers return `x` unchanged.

`infinite` divides by zero. The result is known, and the division also sets a flag in the
processor that a program can read with `fetestexcept`. GCC 16.2 keeps the division for
this flag. With `-fno-trapping-math` it loads the result. Clang 23.1.8 does so in any case.

## Answer

Yes, -0.0.
