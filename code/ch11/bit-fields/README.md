# A bit field and a byte

## Question

`set_mode_packed` and `set_mode_plain` store three bits. Why does the first one
read memory?

## Hint

What else lies in the byte that it writes?

## Explanation

`mode` takes bits 1 to 3. Bit 0 is `ready`, and bits 4 to 15 are `count`. A
processor stores whole bytes, so the code has to load the neighbours, replace the
three bits and store everything. Arm64 has `bfi` for the insertion and needs the
load as well.

In the plain struct, `mode` is a byte of its own. One mask and one store do it.

Reading works the same way. `count_packed` needs a shift, `count_plain` does not.

## Answer

To keep `ready` and `count`. The store is as wide as a byte or more, and the bit
field is not.
