// ANCHOR: pair
#include <string.h>

void copy_16(char *to, const char *from)
{
    memcpy(to, from, 16);
}

void copy_n(char *to, const char *from, size_t n)
{
    memcpy(to, from, n);
}
// ANCHOR_END: pair

// ANCHOR: usual
void copy_usually_16(char *to, const char *from, size_t n)
{
    if (n == 16)
        memcpy(to, from, n);
    else
        memcpy(to, from, n);
}
// ANCHOR_END: usual
