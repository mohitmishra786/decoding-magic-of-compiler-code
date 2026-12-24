/* Exercise 3: low_bits(n) returns a number in which the lowest n bits are 1, for n from 0
 * to 64. One of the 65 answers is wrong. */
#include <stdint.h>

uint64_t low_bits(unsigned n)
{
    return ((uint64_t)1 << n) - 1;
}
