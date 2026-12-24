/* For each shift s, round 2^s / 13 up and find the first x for which the
 * multiplication gives a wrong quotient. The right quotient is counted, not
 * divided, so the compiler cannot use the same trick on both sides. */
#include <limits.h>
#include <stdint.h>
#include <stdio.h>

// ANCHOR: first_wrong
/* The first x from 0 to INT_MAX whose quotient is wrong, or -1. */
static int64_t first_wrong(uint64_t constant, int shift)
{
    uint64_t quotient = 0;
    int remainder = 0;
    for (int64_t x = 0; x <= INT_MAX; x++) {
        if (((uint64_t)x * constant) >> shift != quotient)
            return x;
        if (++remainder == 13) {
            remainder = 0;
            quotient++;
        }
    }
    return -1;
}
// ANCHOR_END: first_wrong

int main(void)
{
    printf("shift    constant  excess  first wrong x\n");
    for (int shift = 30; shift <= 35; shift++) {
        uint64_t power = UINT64_C(1) << shift;
        uint64_t constant = (power + 12) / 13;
        int64_t x = first_wrong(constant, shift);
        printf("%5d  %10llu  %6llu  ", shift, (unsigned long long)constant,
               (unsigned long long)(constant * 13 - power));
        if (x < 0)
            printf("none\n");
        else
            printf("%lld\n", (long long)x);
    }
}
