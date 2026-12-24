# A test for overflow that disappears

## Question

Is there an `int` for which `is_last` returns 1? What does GCC 16.2 at `-O2` think?

## Hint

Mathematically `x + 1` is always larger than `x`. What does C say about the case in
which the `int` is too small for the result?

## Explanation

C17 gives no meaning to a signed addition whose result does not fit. The compiler may
assume that it does not happen. Then `x + 1 < x` is false for every `x`, and the function
returns 0 without an addition.

`fits` has the same mistake in a more useful form. It adds first and looks for the
overflow afterwards. GCC 16.2 happens to keep a test that works. Clang 23.1.8 turns
`total < used` into `more < 0`, which is the same as long as nothing overflows.

`fits_before` compares without a sum that can overflow, for a `used` between 0 and `size`.
`fits_builtin` asks the processor for its overflow flag.

In Rust and Go the overflow is defined. `is_last_rs` returns true for the largest number.
With overflow checks, as in a debug build, Rust stops with a panic there.

## Answer

The author thinks of the largest `int`. The compiler returns 0 for all of them.
