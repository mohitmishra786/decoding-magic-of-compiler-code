# Three choices

## Question

Each of these functions chooses one of two values. Which of them needs a jump?

## Hint

An instruction such as `cmov` gets both values and picks one. What would have to happen
before it in `value_or`?

## Explanation

`larger` has both values in registers. `either` picks the address and then loads once,
because it loads in both cases.

`value_or` may load only if the pointer is not null. A selection would need the loaded
value in every case, and the program would crash for a null pointer. So the load stays
behind a jump.

## Answer

Only `value_or`.
