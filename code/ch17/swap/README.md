# A swap that must not tell

## Question

Code for cryptography swaps two numbers or leaves them, depending on a secret bit. The
time must not depend on the bit. `swap_mask` has no `if`. Does its machine code have a
jump that depends on `secret`?

## Hint

`mask` has only two possible values. What can a compiler do with that?

## Explanation

Clang 23.1.8 for x86-64 sees that `mask` is 0 or all ones. Its vector loop tests the
secret bit and jumps. The result is right, and C says nothing about time.

`swap_hidden` sends the mask through an empty `asm` statement. The compiler has to assume
that any value can come out of it, so the `and` stays.

## Answer

With Clang 23.1.8 for x86-64 at `-O2` it has one. GCC 16.2 uses a conditional move.
