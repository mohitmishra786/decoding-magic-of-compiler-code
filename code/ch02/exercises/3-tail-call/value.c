/* Exercise 3: a linked list holds the digits of a binary number, lowest
 * digit first. value() is right, but it calls itself once per digit, and
 * each call needs a stack frame. Rewrite it so that no call remains in the
 * assembly at -O2. You may add a second function. */
#include <stddef.h>

struct digit { unsigned bit; const struct digit *next; };

unsigned value(const struct digit *d)
{
    if (d == NULL)
        return 0;
    unsigned rest = value(d->next);
    return (rest * 2) ^ d->bit;
}
