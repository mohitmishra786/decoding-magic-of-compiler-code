/* A shift by 64 has no meaning for a number of 64 bits. x86-64 and Arm64 shift by 0 in this
 * case, and the function returned 0. The test for 64 costs one comparison, and GCC and
 * Clang make a selection of it.
 *
 * Common wrong answer: ~(uint64_t)0 >> (64 - n). It is right for 64 and wrong for 0, since
 * the same mistake moved to the other end.
 *
 * Without a test: shift twice, ((uint64_t)1 << n / 2 << (n + 1) / 2) - 1. Each distance is
 * at most 32. */
#include <stdint.h>

uint64_t low_bits(unsigned n)
{
    return n < 64 ? ((uint64_t)1 << n) - 1 : ~(uint64_t)0;
}
