# Four rounds in one

## Question

Both loops, `translate` and `hash`, handle one byte in each round. If four rounds are
written out one after the other, which of the loops gets faster?

## Hint

Which round of `hash` can start before the round before it has ended?

## Explanation

A round of `translate` depends on no other one. The processor works on several of them
at once, and the counter, the comparison and the jump take up room that the work could
use. Writing out four rounds saves three of each.

Every round of `hash` needs `h` from the round before. The processor waits for this
chain and does the counting in the meantime. Writing the rounds out changes nothing.

`hash_groups` changes the arithmetic. It computes the part of four bytes on its own and
multiplies `h` once for all four. The chain is a quarter as long.

## Answer

`translate`. `hash` needs another formula.
