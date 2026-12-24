/* The mask is 0 or all ones, and both keys are read in every case. The empty asm
 * statement hides from the compiler that the mask has only two values.
 *
 * Common wrong answer: the same without the asm. It works with some compilers. Clang
 * 23.1.8 turned such a loop into a jump on the secret in this chapter, and the next
 * version of any compiler may do it here.
 *
 * Another one: secret ? second[i] : first[i], because GCC makes a selection of it. C has
 * no way to ask for that. Libraries for cryptography use a barrier like this one, or
 * assembly. */
#include <stddef.h>
#include <stdint.h>

void choose(uint32_t *to, const uint32_t *first, const uint32_t *second,
            size_t n, uint32_t secret)
{
    uint32_t mask = -(secret & 1);
    __asm__("" : "+r"(mask));
    for (size_t i = 0; i < n; i++)
        to[i] = first[i] ^ (mask & (first[i] ^ second[i]));
}
