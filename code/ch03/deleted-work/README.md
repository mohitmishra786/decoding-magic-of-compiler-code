# A benchmark that measures nothing

## Question

Four functions add up an array. One ignores the sum, one returns it, one hands
it to an empty `asm` statement, and one keeps it in a `volatile` variable.
Which of them contain a loop at `-O2`?

## Hint

Ask for each function what a caller could notice if the loop were gone.

## Explanation

Nobody can notice the loop of `sum_unused`. GCC 16.2 and Clang 23.1.8 delete
it, and the function is a single `ret`. rustc 1.100.1 does the same with a
result that is assigned to `_`.

`sum_returned` gives the sum to its caller, so the loop stays. `sum_kept`
passes the sum to an `asm` statement that contains no instruction. The
compiler does not look inside. It only knows that a value is needed there,
and it has to compute it. The C++ version accepts any type. In Rust the
standard library has `std::hint::black_box` for this purpose.

`sum_volatile` also keeps its loop, but each round now loads the sum from
memory and stores it back. The benchmark times that traffic as well.

Go 1.26.12 keeps the loop of `sumUnused` and removes only the addition.

## Answer

All except the first. To time a computation, use its result in a way that the
compiler must respect and that costs nothing: return it, or pass it to an
empty `asm` statement or to `black_box`.
