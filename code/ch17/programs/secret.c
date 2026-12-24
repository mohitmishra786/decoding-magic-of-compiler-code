/* The secret lies in memory that nobody has set. Valgrind follows such values and
 * reports every jump that depends on one. */
#include <stdint.h>
#include <stdlib.h>
#ifndef SWAP
#define SWAP swap_mask
#endif
void SWAP(uint32_t, uint32_t *, uint32_t *, size_t);

int main(void)
{
    static uint32_t a[64], b[64];
    uint32_t *volatile secret = malloc(sizeof *secret);
    if (!secret)
        return 1;
    SWAP(*secret, a, b, 64);
    free(secret);
}
