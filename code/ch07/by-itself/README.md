# Threads without a pragma

## Question

GCC 16.2 with `-ftree-parallelize-loops=4` runs one of these two loops on four
threads. Which one, and from which length on?

## Hint

Try to compute the second half of each output before the first half.

## Explanation

In `halve`, no round needs another one, and `restrict` says that the arrays do not
overlap. GCC writes a function for the loop and calls `GOMP_parallel`, as it does
for a pragma. It adds a test. Arrays with fewer than 400 elements run in a serial
loop.

In `running`, each round needs the sum of the round before. GCC leaves it serial.
It does not look for the algorithm with two passes that would make it parallel.

Clang 23.1.8 has no such option. `-O3` does not include it in GCC.

## Answer

`halve`, from 400 elements on, which is 100 for each thread. For a loop of the
same kind on a Neoverse N2 we measured that threads pay off from about 5,000
elements, so the limit of the compiler is too low there.
