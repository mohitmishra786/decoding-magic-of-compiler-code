/* Exercise 3: choose() copies one of two keys, and which one is a secret. Somebody who
 * measures the time must not learn it. Write it so that no jump and no address depends
 * on the secret, with GCC and with Clang at -O2. Valgrind checks it. */
#include <stddef.h>
#include <stdint.h>

void choose(uint32_t *to, const uint32_t *first, const uint32_t *second,
            size_t n, uint32_t secret)
{
    for (size_t i = 0; i < n; i++) {
        if (secret & 1)
            to[i] = second[i];
        else
            to[i] = first[i];
    }
}
