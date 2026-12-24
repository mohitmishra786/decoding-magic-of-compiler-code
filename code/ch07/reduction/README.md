# A racy sum and a correct one

## Question

`sum_racy` adds up ten million ones with four threads. All 20 runs on a Neoverse
N2 gave a wrong result. How much is lost each time, a few ones or whole
blocks?

## Hint

Find the instruction that writes the shared variable. How often does it run?

## Explanation

In the listing of `sum_racy`, each thread loads the shared `sum` into a register,
adds its whole block to the register, and stores it at the end. The store of one
thread overwrites the result of another. What gets lost is a whole block.

The compiler may keep `sum` in a register for the whole loop, because the C
standard gives a program with a data race no meaning.

`reduction(+:sum)` gives each thread its own sum, which starts at zero. At the end
one `lock add` puts it into the shared variable. The loop is the same as in the
racy version.

`sum_atomic` is correct too. It runs a `lock add` for each element, and all
threads want the same cache line in each round.

In Rust, the threads borrow the slice for reading and return their sums. A
version in which two threads add to one variable does not compile.

## Answer

Whole blocks. The reduction repairs it for the price of one atomic instruction
per thread.
