# A load that starts early

## Question

`sum_prefetched` asks for each element 32 rounds before it needs it. The array
has 256 MiB and the positions are random, so nearly every element comes from
main memory. How much faster is it than `sum_picked`?

## Hint

One load does not depend on another here. What can the processor do while it
waits for the first?

## Explanation

Main memory answers after about 150 ns on a Xeon 6975P-C, which `follow` shows,
because each of its loads needs the result of the last. `sum_picked` needs only
8 ns per element. The processor runs ahead, finds the next loads by itself and
has about twenty of them under way.

The prefetch adds instructions, 10 against 5 per element, and starts loads that
would soon have started anyway. For positions in order, the lines arrive without
help, and only the extra instructions remain.

The test `i + AHEAD < n` is needed because the loop reads `pick[i + AHEAD]`. The
prefetch instruction never faults, and that load can.

## Answer

About 11% on the Xeon. On a Neoverse N2 it was 7% in one build, and another
build was slower with the prefetch than without. In order, the prefetch
costs 43% on the Xeon. Measure before you keep one.
