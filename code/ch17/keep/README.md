# Keep the positive numbers

## Question

`keep_if` copies the positive numbers of an array. Does it matter for its speed whether
the array is sorted? Does it matter for `keep_always`?

## Hint

For which array can you guess, before you look, whether the next number is positive?

## Explanation

The jump in `keep_if` depends on the data. The processor guesses it and goes on. In a
sorted array it is wrong once. In random data with as many positive numbers as others it
is wrong for every second element.

`keep_always` writes every element and moves on only behind a positive one. The next
element overwrites the others. No jump depends on the data.

The compiler does not make one from the other. `keep_always` writes to places where
`keep_if` never writes, and the array `out` might end there.

## Answer

For `keep_if` it matters a lot. For `keep_always` it does not.
