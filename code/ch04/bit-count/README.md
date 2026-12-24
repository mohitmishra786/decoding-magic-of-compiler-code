# Two ways to count bits

## Question

Two loops count the bits that are set in a number. One shifts the number
right and adds the lowest bit. The other clears the lowest set bit until
nothing is left. Which one becomes a single instruction?

## Hint

Count how often each loop runs for `x = 0x80000000`.

## Explanation

The loop with `x &= x - 1` runs once for each set bit. Its number of
iterations is the bit count, and GCC 16.2 and Clang 23.1.8 have a rule for
exactly that. With `-march=x86-64-v3` they emit `popcnt`, and on Arm64
`cnt` with `addv`. rustc 1.100.1 does the same.

The loop with `x >>= 1` runs once for each position up to the highest set
bit. Neither compiler has a rule that turns its sum into a bit count, so the
loop stays.

`count_swar` adds neighbouring bits in pairs, then in fours, then in bytes.
Both compilers know this formula too. `__builtin_popcount` says directly what
is wanted.

Baseline x86-64 has no `popcnt`. There the loop stays a loop in both
compilers. For the builtin GCC calls `__popcountdi2` and Clang emits the
formula of `count_swar`.

## Answer

The loop that clears the lowest bit. The compiler recognises patterns, not
meanings. Say what you mean with `__builtin_popcount` in C, `count_ones` in
Rust or `bits.OnesCount32` in Go, and give the compiler a target that has the
instruction.
