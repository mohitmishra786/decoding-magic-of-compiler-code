# A division that stays in the loop

## Question

`x * y` and `x / y` have the same value in every round. In which function is it
computed only once?

## Hint

Call both functions with `y = 0` and an array without a positive number.

## Explanation

The product can be computed in front of the loop, whatever happens later. If no
element is positive, one multiplication was wasted.

The quotient cannot. With `y = 0` and no positive element, the program is correct and
never divides. A division in front of the loop would stop it. The compiler does not
know that this will not happen, so the division stays behind the test.

`quotient_once` moves the division by hand and guards it.

## Answer

Only in `with_product`.
