# Four ways to pass a comparison

## Question

`sort_pointer` and `sort_lambda` call the same template of the C++ library with the
same comparison. Why is one of them faster?

## Hint

What is the type of the third argument of `std::sort` in each case?

## Explanation

A lambda has a type of its own. The compiler makes a version of `std::sort` for this
type, and in this version there is only one comparison that can be meant. It is
inlined.

`bool (*)(int, int)` is the type of every function that takes two numbers. The
version of `std::sort` for this type has to call through the pointer, about 20
million times for a million numbers.

`qsort` is a compiled function in the C library, so its comparison is always a call.
In Rust a closure has its own type too.

## Answer

The type of the lambda names the function, and the type of the pointer does not.
