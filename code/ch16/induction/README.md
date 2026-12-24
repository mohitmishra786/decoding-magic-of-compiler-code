# A counter that becomes an address

## Question

`table` multiplies in each round, and the address `a[i]` needs another multiplication
by 4. How many multiplications does the loop of the compiled function have?

## Hint

By how much does `i * step + 5` change from one round to the next?

## Explanation

It changes by `step`, every time. So the compiler keeps the current value in a
register and adds `step`. The address changes by 4, and an addition is enough for it
too. The counter `i` is then used for nothing but the end test, and GCC compares the
address with the end of the array in its place.

`sum_index` and `sum_pointer` are the same loop, written with an index and with a
pointer. At `-O1` GCC 16.2 gives both a loop of the same five instructions.

## Answer

None.
