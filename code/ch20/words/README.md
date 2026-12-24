# Eight characters at once

## Question

`total_words` finds the end of a number without a jump. `total_halves` calls the same code
at two places of the text. Both run on one core. Is one of them faster?

## Hint

What does the processor have to know before it can load the next field?

## Explanation

The address of a field depends on the length of the field before. So every load waits for
the last one, and the instructions form a chain. The processor has room for more work and
nothing to do.

`total_halves` starts a second chain in the middle of the text. The two do not depend on
each other, and they run at the same time.

## Answer

`total_halves` is almost twice as fast.
