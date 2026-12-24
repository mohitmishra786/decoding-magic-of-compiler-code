# A size that is known

## Question

`copy_usually_16` has two branches with the same call of `memcpy`. What can that
be good for?

## Hint

What does the compiler know about `n` inside the first branch?

## Explanation

For `copy_16`, both compilers replace the call by one load and one store of 16
bytes. For `copy_n` they jump to the library, which has to choose a method for
the size on each call.

In `copy_usually_16`, `n` is 16 inside the first branch. GCC 16.2 uses that and
copies with two instructions. Other sizes go to the library.

Clang 23.1.8 finds that both branches do the same and merges them. One call is
left. `memcpy(to, from, 16)` with the literal size says the same thing without
depending on the order of the passes.

## Answer

It gives the usual size a path of its own. It works with GCC 16.2 and not with
Clang 23.1.8, so read the listing when you use it. A profile finds the usual size
without a change in the source.
