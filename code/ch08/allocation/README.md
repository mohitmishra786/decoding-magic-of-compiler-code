# An allocation that disappears

## Question

`through_heap` allocates memory for one number, uses it and frees it. Which of
these three calls is left at `-O2`?

## Hint

Who could notice that the memory was never taken?

## Explanation

GCC 16.2 and Clang 23.1.8 know what `malloc` and `free` do. The pointer never
leaves the function, so nobody can see the difference. The value stays in a
register, and the function is one instruction.

`new_box` returns the pointer. The allocation has to happen.

Go 1.26.12 asks the same question for every variable. `throughPointer` keeps the
number in a register, `newBox` calls `runtime.newobject`. The option
`-gcflags=-m` prints the decision.

rustc 1.100.1 removes the allocation in `through_heap_rs`. One call remains, to a
function that allocates nothing. The standard library calls it so that no
program can leave out a part of the runtime that is not stable yet.

## Answer

None in C. Return the value and not a pointer to it, and the allocator is not
needed.
