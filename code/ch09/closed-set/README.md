# A closed set of types

## Question

`area_variant` works for three types and has no table of functions. How does it
find the right code, and what do you give up?

## Hint

Look for the byte at offset 8.

## Explanation

A `std::variant` stores the number of its type beside the value. The compiler
knows all types in the list, so it compares the number and inlines all three
bodies. The objects lie in the array and not behind pointers.

`total_area` is a template. Each type gets its own loop, the call disappears, and
Clang 23.1.8 makes vector code at `-O2`. GCC 16.2 keeps the loop scalar at that
level.

With a million shapes in random order on an AMD EPYC 9V74, a virtual call takes
6.15 ns, the variant 4.56 ns, and one array per type 0.43 ns. The variant also
mispredicts its comparisons. The separate arrays have nothing to predict.

## Answer

It compares a number. In return, nobody can add a type without changing the list
and building every file that uses it again.
