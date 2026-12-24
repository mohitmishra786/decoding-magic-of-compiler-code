# The type of an index

## Question

Three functions add the same elements. The index is an `int`, an `unsigned` or a
`size_t`. Which one stays scalar with GCC at `-O3`, and why?

## Hint

What is `start + i` when `start` is 4,294,967,295 and `i` is 1?

## Explanation

Unsigned addition wraps around. After element 4,294,967,295 the next one could be
element 0. GCC 16.2 keeps this possibility and computes each address again from the
32-bit index: `mov ecx, esi` clears the upper half. It writes no vector loop.

Clang 23.1.8 tests before the loop whether the index can wrap. If not, it takes a
vector loop.

Signed overflow has no meaning in C, so an `int` index goes up by one each time,
and the compiler can move a pointer through the array. `size_t` is as wide as an
address, so a wrapped index is a wrapped address, and nothing has to be computed
twice.

## Answer

`sum_unsigned`. The compiler has to respect that `start + i` may wrap to 0.
