# Bounds checks in a dot product

## Question

`dot_index` in Rust reads `a[i]` and `b[i]` for `i` below `n`. Each access is
checked. How many checks run for two slices of 1,000 elements?

## Hint

The compiler knows both lengths and `n` before the loop starts.

## Explanation

rustc 1.100.1 takes the smallest of `n` and the two lengths. Below that number
no check can fail, so those rounds run as a vector loop without any check. The
rounds that are left, at most 32 of them, run in a second loop with both checks.
An index that is too large still stops the program at the right element.

`dot_zip` has no index, and `dot_slice` cuts both slices to `n` elements before
the loop. Both need no check in the loop, and their rest also gets a short vector
loop.

Go 1.26.12 runs both checks in every round of `dotIndex`. `dotSlice` cuts the
slices first and has none in the loop. Neither is vectorized.

C has no checks. If `n` is too large, `dot` reads past the arrays.

## Answer

In Rust, two for each of the last 32 rounds or fewer. In Go, two for every round.
Iterators or a cut before the loop remove them in both languages.
