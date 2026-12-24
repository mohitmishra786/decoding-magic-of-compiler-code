# One C function for each instruction

## Question

What does each of these small functions compile to? Cover the listings and
write down one or two instructions for each.

## Hint

The arguments are already in registers when the function starts, and the
result has to be in `eax` when it ends.

## Explanation

`add` needs one `lea` or `add`. `load` and `store` are one `mov` each, with
the address in brackets. `field` adds the offset 8 of the member `z` to the
address, and `element` adds the index times 4. `field_of_element` needs the
index times 12. No address can multiply by 12, so the compiler first computes
three times the index.

`count_zero` contains a test and a jump. `larger` contains a comparison and a
conditional move, `cmov`, which copies a register only if a condition holds.

`from_signed` and `from_unsigned` read one byte. `movsx` fills the upper bits
with copies of the sign, and `movzx` fills them with zeros.

`total` is a loop. GCC 16.2 removes the counter and compares the address with
the end of the array.

`area_O0` shows the same multiplication without optimisation. The arguments
travel through memory, although nothing requires it.

The Rust function `element_rs` first compares the index with the length and
calls a panic function if it is too large. C has no such check.

## Answer

Most of them become one or two instructions and a `ret`. Read a listing by
asking for each instruction where its inputs come from.
