# A jump through a table

## Question

`step` has six cases with different work in each. How many comparisons does the machine
code make to find the right one? What does `step_trusting` save?

## Hint

The cases are 0, 1, 2, 3, 4 and 5. Think of an array of addresses.

## Explanation

On x86-64, GCC 16.2 and Clang 23.1.8 write a table with the address of the code for each
case. The function compares `op` with 5, loads an address and jumps to it. The number of
cases does not matter. For Arm64 both want more cases, and they compare `op` with one
after the other.

`__builtin_unreachable()` promises that `op` is never outside of the cases. The
comparison is then useless and disappears. A wrong `op` loads something that is no
address and jumps there.

## Answer

One with a table. `step_trusting` saves this one.
