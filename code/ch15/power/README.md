# A power with a known exponent

## Question

`power` has a loop. How many jumps are left in `cube`, which calls it with the
exponent 3? And how many in the Go version?

## Hint

Write the body of `power` in place of the call, with 3 for `exponent`. Then go
through the loop by hand.

## Explanation

After inlining, the loop has a known number of rounds. GCC 16.2, Clang 23.1.8 and
rustc 1.100.1 write all of them one after the other and delete the counter. The
first multiplication is by 1, and it goes away as well.

`cube_apart` calls a function that the compiler may not look into. It sets the
second argument and jumps to the loop. The function gets both arguments at run time
and has to be ready for every exponent.

Go 1.26.12 inlines `power` as well. It does not unroll loops, so the loop with its
counter stays in `cube`.

## Answer

None in C and Rust, only two multiplications. In Go the loop stays.
