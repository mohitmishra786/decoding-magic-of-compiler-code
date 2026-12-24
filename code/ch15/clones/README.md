# Functions with a suffix

## Question

`power` has the attribute `noinline`. Does `volume` still pass the exponent 3 to it?

## Hint

Look at the name behind `call`, and at the code under that name.

## Explanation

`noinline` forbids one thing, the copy of the body in the caller. GCC 16.2 may still
change the function. It makes a version of `power` for the exponent 3 and calls it
`power.constprop.0`. That version has no loop.

`weight` takes a pointer and needs one member. GCC loads the member in the caller
and passes the number. The new function is called `weight.isra.0`.

Clang 23.1.8 writes the constant into `power` as well, and keeps the name, since no
other caller exists.

With `__attribute__((noipa))`, GCC treats the function as if it were in another
file. Clang has no such attribute.

## Answer

No. The argument is gone.
