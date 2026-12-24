#include <stddef.h>
#include <stdint.h>

// ANCHOR: mask
void swap_mask(uint32_t secret, uint32_t *a, uint32_t *b, size_t n)
{
    uint32_t mask = -(secret & 1);
    for (size_t i = 0; i < n; i++) {
        uint32_t t = mask & (a[i] ^ b[i]);
        a[i] ^= t;
        b[i] ^= t;
    }
}
// ANCHOR_END: mask

// ANCHOR: hidden
void swap_hidden(uint32_t secret, uint32_t *a, uint32_t *b, size_t n)
{
    uint32_t mask = -(secret & 1);
    __asm__("" : "+r"(mask));
    for (size_t i = 0; i < n; i++) {
        uint32_t t = mask & (a[i] ^ b[i]);
        a[i] ^= t;
        b[i] ^= t;
    }
}
// ANCHOR_END: hidden
