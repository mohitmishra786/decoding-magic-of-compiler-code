/* A uint32_t may not be written through a uint16_t pointer, C17 6.5 paragraph
 * 7. GCC 16.2 at -O2 assumes that the store of low does not change *word. It
 * writes both values and returns the one from before, with the lower half still
 * empty. Clang 23.1.8 loads the word again, and nothing promises that it always
 * will. One expression on the whole word needs no second pointer, and it does
 * not depend on the byte order either.
 *
 * Common wrong answer: a compiler barrier or volatile. It often hides the
 * problem, and the access is still undefined. */
#include <stdint.h>

uint32_t replace_low(uint32_t *word, uint16_t low)
{
    *word = (*word & 0xFFFF0000u) | low;
    return *word;
}
