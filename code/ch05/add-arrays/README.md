# One loop, four parts

## Question

`add_arrays` adds two arrays and stores the sums in a third. The line that does
the work becomes one vector instruction. Why does GCC 16.2 emit about ninety
instructions at `-O3 -march=x86-64-v3`, and why only eight for `add_1024`?

## Hint

Call `add_arrays(a + 1, a, b, n)` in your head and follow the values.

## Explanation

The function has to be right for every call that C allows. `c` may point into
`a`, and `n` may be 0, 3 or 21. So GCC 16.2 first tests that there are enough
elements, then that `c` does not start 1 to 7 elements behind `a` or `b`. If a
test fails, a scalar loop does the work. The vector body handles 8 elements per
round, and a tail handles the rest.

`add_apart` promises with `restrict` that nothing overlaps, so the second test
and the scalar loop disappear. `add_1024` fixes the count as well. 1024 is a
multiple of 8, so there is no tail, and only the body is left.

`std::transform` in C++ is inlined to the same loop as `add_arrays`, with the
same tests.

With `-march=armv9-a`, GCC 16.2 needs no tail at all. SVE has a mask that
switches lanes off, and the last round uses only as many as there are elements.

At `-O2`, GCC 16.2 keeps `add_arrays` scalar, because the extra code costs more
than its cost model accepts at that level. Clang 23.1.8 vectorizes it at `-O2`.

## Answer

The other instructions answer questions that the source leaves open. Say in the
source what you know: `restrict` for arrays that are apart, and a constant count
if you have one.
