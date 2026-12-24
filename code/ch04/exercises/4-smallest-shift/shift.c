/* Exercise 4: for a divisor d, take m = 2^s / d rounded up. Return the
 * smallest s for which (x * m) >> s equals x / d for every x from 0 to max.
 * d is at least 1, max at least d - 1, and both are below 2^31.
 *
 * This first attempt always returns the same shift, which is safe for no
 * reason that it states and is rarely the smallest. */
#include <stdint.h>

int smallest_shift(uint32_t d, uint32_t max)
{
    (void)d;
    (void)max;
    return 62;
}
