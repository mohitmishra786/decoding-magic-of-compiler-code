# Counters on one cache line

## Question

Four threads count to a million, each in its own counter. Why does an addition
take 46 ns when the counters are neighbours in an array, and 4 ns when each is
aligned to 64 bytes?

## Hint

How many counters of 8 bytes fit into a cache line of 64 bytes?

## Explanation

A core must own a cache line exclusively before it writes to it. All four
counters lie on one line, so each write takes the line away from the core that
wrote last. The threads share no variable, and they share the line. That is
false sharing.

`_Alignas(64)` in C and `#[repr(align(64))]` in Rust put each counter on its own
line. The array grows from 32 to 256 bytes.

The counters are atomic so that each addition goes to memory. For `count_plain`,
GCC 16.2 and Clang 23.1.8 replace the loop by one addition, and the effect
disappears together with the loop.

## Answer

The line travels between the cores. On the Neoverse N2, an addition takes 4.1 ns
on a line of its own, 20 ns with two threads on one line, and 46 ns with four.
