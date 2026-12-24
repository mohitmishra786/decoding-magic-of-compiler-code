# A shift by 32

## Question

What is `1u << 32` for a 32-bit number? 0 or 1?

## Hint

x86-64 and Arm64 look only at the lowest five bits of the distance. A compiler that
computes the result itself may have another opinion.

## Explanation

C17 leaves the result undefined, because processors differ. The two answers can come from
the same program. `bit(32)` at run time shifts by 0 and gives 1. In `bit_32` GCC 16.2
computes the result while compiling and returns 0. Clang 23.1.8 does not even set the
register. The caller finds whatever was in it.

Go defines the result as 0, and the compiled function has two more instructions for it. In
Rust, `checked_shl` returns `None`, and `<<` with a distance that is too large panics when
overflow checks are on.

## Answer

In C there is no answer.
