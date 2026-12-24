# What the pragma becomes

## Question

`scale` has a loop and a pragma. Compile it with GCC 16.2 at `-O2 -fopenmp` and
look for the loop in the listing of `scale`. Where is it, and who decides which
thread runs which rounds?

## Hint

The listing calls a function of libgomp and passes it two addresses.

## Explanation

The compiler moves the loop into a function of its own, `scale._omp_fn.0`. In
its place, `scale` stores `a`, `factor` and `n` in a block on the stack and calls
`GOMP_parallel` with the address of the function and the address of the block.

The runtime calls the function on every thread. Each thread asks for the number
of threads and for its own number. It divides `n` by the number of threads and
finds its first and last round. Nobody hands out work.

`GOMP_parallel` returns after the last thread has finished. This call and the
waiting cost about 1.1 microseconds with four threads on a Neoverse N2, whether
the loop has ten rounds or ten million.

Clang 23.1.8 does the same with `__kmpc_fork_call` from libomp. Without
`-fopenmp`, both compilers ignore the pragma, and `scale` equals `scale_serial`.

## Answer

The loop is in a function that the compiler wrote, and each thread computes its
own share there. On the Neoverse N2 the parallel version pays off from about
5,000 elements of this loop.
