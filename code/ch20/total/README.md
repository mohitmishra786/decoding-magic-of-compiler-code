# One column of a table

## Question

Each function adds up the third column of a text with four numbers in each line. Which
of them takes more time for each line when the text gets longer?

## Hint

What does `sscanf` have to know about its first argument, before it reads a number?

## Explanation

`sscanf` in glibc looks for the end of the string at each call. In a text with many
lines, the end is far away, and every line pays for the whole rest of the text.

The other functions read each byte once or a few times. `total_digits` jumps after every
byte, and the lengths of the numbers decide how often a guess is wrong.

## Answer

Only `total_sscanf`.
