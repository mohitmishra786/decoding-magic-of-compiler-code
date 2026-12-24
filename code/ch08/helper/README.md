# The same helper in another file

## Question

`adjust_here` and `adjust_there` do the same work. At `-O3 -march=x86-64-v3` one
handles eight numbers per round, the other calls a function for each. What would
the compiler have to know to treat both alike?

## Hint

List everything that a function may do besides returning a value.

## Explanation

A function in another file may change memory, print, or never return. The
compiler sees a declaration and must allow for all of this. It loads one number,
calls, stores the result, and starts again.

With the body in the same file, the call is replaced by an addition and a shift,
and the loop becomes vector code.

`-flto` runs the optimiser again when the program is linked, over all files. The
program in `code/ch08/lto/` shows that the call disappears with GCC 16.2 and
Clang 23.1.8.

`weigh` shows a third way. `__attribute__((const))` promises that `weight` has no
effect and depends on its argument only. GCC then calls it once, before the loop.
The promise is not checked.

## Answer

The body of the helper. Put it into a header as `static inline`, or build with
`-flto`. On a Xeon 6975P-C, either way takes 0.07 ns per number against 0.51 ns.
