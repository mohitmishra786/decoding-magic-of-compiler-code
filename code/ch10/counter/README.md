# A counter behind a pointer

## Question

`sum_into_int` and `sum_into_float` count the same thing. Which of them keeps the
count in a register during the loop, and why?

## Hint

Which types may an `int` be accessed through? C17 lists them in 6.5, paragraph 7.

## Explanation

`total` in `sum_into_int` is an `int *`, and `a` points to `int`. The counter
might be an element of the array. GCC 16.2 stores it in every round, so that the
next load sees the change. Clang 23.1.8 tests whether the counter lies inside the
array, and has a vector loop for the case that it does not.

In `sum_into_float` the counter is a `float`. A store to it cannot change an
`int`, and both compilers store once, after the loop.

The three small functions show the rule alone. `same_type` and `bytes` load `*a`
again, and `other_type` returns the constant 1. A character type may point to
anything. With `-fno-strict-aliasing`, `other_type` loads as well.

## Answer

`sum_into_float`. An `int` and a `float` cannot be the same object, and two `int`
can. A local variable for the count removes the question.
