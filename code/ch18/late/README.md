# A test that comes too late

## Question

Both functions do the dangerous thing first and test afterwards. Which of the two tests
is still in the machine code?

## Hint

After `u->age` the compiler knows something about `u`. After `sum / people` it knows
something about `people`.

## Explanation

Loading through a null pointer has no meaning in C, and neither has a division by zero. A
program without mistakes can reach the test only with a good pointer, or with a number
other than 0. For such a program the test is useless, and the compiler may drop it.

Which one it drops depends on the compiler. GCC 16.2 drops the test for the null pointer
and keeps the one for 0, and it even moves that one in front of the division. Clang 23.1.8
does it the other way round.

In `age_checked` the test comes first, and then both compilers keep it.

## Answer

One of them with each compiler, and not the same one.
