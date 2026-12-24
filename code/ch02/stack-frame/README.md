# What a function keeps on the stack

## Question

`step_and_keep` needs `x` after a call. Where is `x` while the call runs?

## Hint

`step` may overwrite `edi`, in which `x` arrived.

## Explanation

The calling convention divides the registers into two groups. A called
function may overwrite the first group, and `edi` belongs to it. It has to
give back the second group unchanged, and `rbx` belongs to that one. So the
compiler copies `x` to `ebx`. Since `step_and_keep` is itself a called
function, it first saves the old value of `rbx` with `push` and restores it
with `pop`.

`first_of_four` hands the address of an array to `fill`. The array needs a
place in memory, so the function moves the stack pointer down. The amount is
larger than 16 bytes, because the stack pointer has to be a multiple of 16
before each `call`.

## Answer

`x` waits in a register that the called function must preserve. Arrays and
other values with an address live on the stack.
