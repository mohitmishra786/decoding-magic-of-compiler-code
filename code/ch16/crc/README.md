# A checksum without its inner loop

## Question

`crc_if` tests one bit after the other. How many jumps are left in the machine code for
one byte?

## Hint

The eight steps for a byte depend on nothing but the lowest eight bits of `crc`. How
many different results can they have?

## Explanation

There are 256 results, and a table can hold them. Clang 23.1.8 recognises the loop as a
cyclic redundancy check, computes the table while compiling and puts one look-up in the
place of eight steps. rustc 1.100.1 does the same with the Rust version.

GCC 16.2 recognises it as well. Its table is made for the other order of the bits, so it
reverses the bits of `crc` before the look-up and once more after it.

`crc_bits` hides the value from the optimiser and keeps the eight steps. It is there for
the measurement.

## Answer

None for the bits. Only the loop over the bytes is left.
