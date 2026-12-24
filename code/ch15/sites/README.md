# One body or a thousand

## Question

Both functions compute the same number with 1024 uses of `mix`. One calls it, and
the other has the body 1024 times. Which one is faster, and by how much?

## Hint

One copy of `mix` takes more than 100 bytes. Multiply that by 1024, and compare it
with the size of the cache for instructions.

## Explanation

The copied version saves 1024 calls and returns. Its code does not fit into the first
level of the instruction cache, which has 32 or 64 KB. We expected it to be slower for
that reason.

It is not. The code runs in a straight line, so the processor can fetch the next lines
long before it needs them. And the time comes from somewhere else. Each step of `mix`
needs the result of the step before, and this chain is as long in both versions.

The times are in `results/ch15/`, and the sizes in `results/ch15/size.txt`.

## Answer

They take the same time on all four processors that we measured. The copies cost only
size.
