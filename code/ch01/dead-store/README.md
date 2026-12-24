# A store that nobody reads

## Question

Both functions store 1 and then 2 at the same address. How many stores are
left in the assembly of each?

## Hint

Who could look at the memory between the two stores?

## Explanation

In `set_twice` nothing runs between the stores. No correct program can see the
1, so GCC 16.2 and Clang 23.1.8 remove the first store.

In `set_around_call` the function `report` runs in between. Its body is in
another file, and the caller may have given `report` access to the same
address. The compiler has to assume that `report` reads it. Both stores stay.

## Answer

One store in the first function and two in the second. A store is dead when
its value is overwritten before anything can read it. To get the shorter code
in the second function, store once, after the call, if `report` does not need
the first value.
