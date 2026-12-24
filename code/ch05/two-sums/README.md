# Two sums

## Question

Two functions add up an array, one with `int` and one with `float`. With eight
lanes, one is about seven times as fast as before and the other is not faster at
all. Which one, and why?

## Hint

Is `(a + b) + c` always equal to `a + (b + c)`?

## Explanation

For integers it is, so the compilers keep one sum per lane and join the lanes
at the end. For floats it is not, because each addition rounds. A different
order can give a different result, and the C standard fixes the order. GCC 16.2,
Clang 23.1.8 and rustc 1.100.1 all add the floats one after the other. Each
addition waits for the one before.

`sum_reordered` allows another order with `#pragma omp simd reduction(+:sum)`
and `-fopenmp-simd`. Then the loop is one packed addition. `sum_lanes_rs` gets
the same code in Rust without a permission: it writes the eight sums out, so the
order in the source is the order of the vector loop.

Go 1.26.12 does not vectorize either loop.

## Answer

The sum of the integers. To speed up the other one, allow a new order for this
loop, or write the lanes yourself. Both change the last digits of the result.
