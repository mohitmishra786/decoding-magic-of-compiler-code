# A length that is computed again

## Question

Both functions call `strlen(s)` in the condition of the loop. GCC 16.2 and Clang
23.1.8 move the call out of the loop in `count_spaces` and leave it inside in
`replace_spaces`. What does the second loop do that the first does not?

## Hint

Which value, stored into the string, would change its length?

## Explanation

The compiler knows that `strlen` only reads memory and that its result depends on
the string alone. `count_spaces` writes nothing, so the second call would give
the same result as the first. One call before the loop is enough.

`replace_spaces` stores into the string. A stored zero would end the string
earlier. The store here is always `'_'`, but the compiler would have to conclude
from this that the end of the string stays where it is. Neither compiler does.

A string of n characters now costs n times n steps. On a Xeon 6975P-C, 100,000
characters take 65 ms with the call in the loop and less than 0.1 ms without.

## Answer

It writes to the string. Compute the length once before the loop, as
`replace_once` does.
