/* Exercise 1: replace_low() puts a new value into the lower 16 bits of a word
 * and returns the new word. At -O0 the result is right. At -O2 it is not, for at
 * least one of the compilers. Find the rule of C that the function breaks, and
 * repair it. The repaired version must work at every level without a special
 * flag. */
#include <stdint.h>

uint32_t replace_low(uint32_t *word, uint16_t low)
{
    *word &= 0xFFFF0000u;
    *(uint16_t *)word = low;
    return *word;
}
