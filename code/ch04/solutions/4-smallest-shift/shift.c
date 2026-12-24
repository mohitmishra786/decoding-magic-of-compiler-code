/* m is too large by e / d, where e = m * d - 2^s. The product is therefore
 * too large by x * e / d, measured in units of 2^s / d. The quotient goes
 * wrong when that error lifts x over the next multiple of d. The value with
 * the shortest way to go is the last one below a multiple, and among those
 * the largest has the largest error. One test decides: worst * e < 2^s.
 *
 * Common wrong answer: test x = max only. When max is not just below a
 * multiple of d, it has room for an error that a smaller x does not have. */
#include <stdint.h>

int smallest_shift(uint32_t d, uint32_t max)
{
    uint64_t worst = ((uint64_t)max + 1) / d * d - 1;
    for (int s = 0;; s++) {
        uint64_t power = UINT64_C(1) << s;
        uint64_t m = (power + d - 1) / d;
        uint64_t e = m * d - power;
        if (worst * e < power)
            return s;
    }
}
