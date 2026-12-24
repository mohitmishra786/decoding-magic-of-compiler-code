/* With a shift of 34 the constant is 2454267027 and exceeds 2^34 / 7 by 5/7.
 * That is too much for large x: the first wrong quotient is at 3435973841.
 * The first shift with a small enough error is 35, and its constant, 4908534053, needs 33 bits. The
 * product with a 32-bit x then needs 65 bits, one more than we have.
 *
 * So multiply by the low 32 bits of the constant and add the missing
 * 2^32 * x by hand: high = x * 613566757 / 2^32, and the quotient is
 * (high + x) >> 3. The sum can overflow 32 bits, so take half of the
 * difference first: (x - high) / 2 + high is (x + high) / 2, and two more
 * shifts finish the division.
 *
 * Common wrong answer: (high + x) >> 3 in 32 bits. It loses the carry for
 * large x. */
#include <stdint.h>

uint32_t udiv7(uint32_t x)
{
    uint32_t high = (uint32_t)(((uint64_t)x * 613566757u) >> 32);
    return (((x - high) >> 1) + high) >> 2;
}
