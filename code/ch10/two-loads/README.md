# A value that is loaded twice

## Question

`add_twice` adds `*x` to two numbers and loads it twice. Why, and which of the
other three versions gives the same results for every call?

## Hint

Call it with `a` and `x` equal, by hand, with the number 5.

## Explanation

In `add_twice(&n, &m, &n)` the first addition changes the number that the second
one adds. If `n` is 5, it becomes 10, and `m` grows by 10. A compiler that kept
the 5 in a register would change this result.

`add_twice_local` reads the number once in the source, so `m` grows by 5. That
is another meaning for the call above and the same for all others.
`add_twice_restrict` makes such a call undefined. In Rust the call does not
compile, because `n` may not be borrowed as `&mut` and as `&` at the same time.

All three load once, and their listings are the same three instructions.

## Answer

The second load is needed when `x` and `a` point to one object. No other version
gives the same result for that call.
