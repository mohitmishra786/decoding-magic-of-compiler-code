# `lea` as an adder

## Question

How many instructions does `x * 5 + 7` need on x86-64? How many
multiplications does `x * 9 + y * 7 + 3` need?

## Hint

An x86-64 address can hold a base register, an index register times 1, 2, 4
or 8, and a constant. `lea` computes such an address and reads no memory.

## Explanation

`x * 5` is `x + x * 4`, which has the shape of an address. GCC 16.2 puts the
constant 7 into the same address and needs one instruction:
`lea eax, [rdi+7+rdi*4]`. Clang 23.1.8 uses `lea` for the product and `add`
for the constant.

`y * 7` does not fit into one address. Both compilers compute `y * 8` inside
an address and subtract `y` afterwards.

Arm64 has no `lea`. Its `add` can shift the second operand to the left, so
`x * 5` is `add w0, w0, w0, lsl 2`. The constant needs a second `add`.

## Answer

One instruction with GCC 16.2, two with Clang 23.1.8, and no multiplication
in either function. The rewrite is allowed because integer addition and
multiplication give the same 32 bits in every order. To get the short form,
write the plain formula. Shifts written by hand give the same code.
