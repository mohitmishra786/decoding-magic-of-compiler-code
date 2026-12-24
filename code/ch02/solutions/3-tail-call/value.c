/* value() does work after the call: it doubles the result and puts in the
 * digit. The caller's frame has to stay. When the partial result and the
 * weight of the next digit travel along as arguments, nothing is left to do
 * after the call. It is a tail call, and both compilers turn it into a jump
 * back to the start.
 *
 * Common wrong answer: only an accumulator without the weight. It puts the
 * digits together in reverse order. */
#include <stddef.h>

struct digit { unsigned bit; const struct digit *next; };

static unsigned value_from(const struct digit *d, unsigned sum, unsigned weight)
{
    if (d == NULL)
        return sum;
    return value_from(d->next, sum + d->bit * weight, weight * 2);
}

unsigned value(const struct digit *d)
{
    return value_from(d, 0, 1);
}
