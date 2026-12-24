// ANCHOR: c
#include <string.h>

unsigned bits_memcpy(float x)
{
    unsigned bits;
    memcpy(&bits, &x, sizeof bits);
    return bits;
}

unsigned bits_union(float x)
{
    union { float f; unsigned bits; } u = {.f = x};
    return u.bits;
}
// ANCHOR_END: c
