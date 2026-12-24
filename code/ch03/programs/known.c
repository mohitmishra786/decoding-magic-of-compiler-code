// ANCHOR: known
#include <stdint.h>

static uint32_t hash(const char *s)
{
    uint32_t h = 2166136261u;
    while (*s)
        h = (h ^ (unsigned char)*s++) * 16777619u;
    return h;
}

uint32_t benchmark(void)
{
    return hash("compiler");
}
// ANCHOR_END: known
