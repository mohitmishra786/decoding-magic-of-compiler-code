# Overflow in C and in Rust

## Question

May a compiler replace `x * 2 / 2` by `x`?

## Hint

Try `x = 2000000000` with 32-bit arithmetic that wraps around.

## Explanation

With wrapping arithmetic 2000000000 * 2 is -294967296, and half of that is
-147483648. The expression is `x` only when the product fits.

C makes signed overflow undefined (C17, 6.5 paragraph 5). A compiler may
assume that it does not happen, and GCC 16.2 and Clang 23.1.8 return `x`
unchanged. Unsigned arithmetic wraps by definition, so both keep the effect:
they clear the top bit.

Rust defines overflow. A debug build panics and a release build wraps, so
rustc 1.100.1 doubles and halves. `unchecked_mul` makes overflow undefined
for one operation, and the function then compiles like the C version.

## Answer

In C with a signed type, yes. In C with an unsigned type and in Rust, no. The
freedom comes from the language, and Rust gives it only to code that asks for
it inside `unsafe`.
