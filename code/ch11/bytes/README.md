# Four bytes become one load

## Question

`read_little` loads four bytes and puts them together with shifts. What do the
compilers make of it, and what changes for the other byte order?

## Hint

Compare `read_little` and `read_big` on both machines.

## Explanation

GCC, Clang, rustc and Go recognise the pattern. On a machine that stores the
lowest byte first, `read_little` is an ordinary 32-bit load. x86-64 and Arm64
Linux both do. `read_big` needs the bytes in reverse order, and gets `bswap` on
x86-64 and `rev` on Arm64.

The Go version also has one comparison, because it checks that the slice has four
bytes. The line `_ = p[3]` makes it one check and not four.

The source does not depend on the byte order of the machine, and a pointer with
any alignment is fine.

## Answer

One load. The other order adds one instruction.
