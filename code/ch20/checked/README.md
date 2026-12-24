# Fast for the usual line

## Question

`usual` checks every line for its commas, its digits and its end. How much slower does this
make the loop?

## Hint

How often does one of these jumps go the other way?

## Explanation

In a good text, no check ever fails. The processor guesses each jump correctly, and a jump
that is guessed correctly costs almost nothing.

A line of another form goes to `careful`, which reads it byte by byte. It accepts a minus
sign and refuses a line without a number.

## Answer

By less than ten percent with GCC 16.2, on all processors that we measured.
