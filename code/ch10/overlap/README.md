# The overlap check

## Question

`saxpy` may be called with overlapping arrays. How does the compiler make a
vector loop of it all the same, and for which distance does it refuse?

## Hint

Look for a subtraction of the two pointers in front of the loop of GCC 16.2.

## Explanation

GCC computes `y - x - 4` as an unsigned number and compares it with 24. A result
up to 24 means that `y` starts 4 to 28 bytes behind `x`. Then a block of eight
elements would load values that the same block changes, and the scalar loop runs.
In every other position the order of loads and stores does not matter.

Clang 23.1.8 compares the start of each array with the end of the other. Any
overlap leads to the scalar loop, also two equal arrays.

`saxpy_restrict` and the Rust version have no test. `sum_of_seven` has one test
for each array that is read. `scatter` takes the positions from an array, so two
of them may be equal, and no short test can exclude it. It stays scalar.

## Answer

It writes two loops and chooses at run time. GCC takes the scalar one if `y`
starts one to seven elements behind `x`.
