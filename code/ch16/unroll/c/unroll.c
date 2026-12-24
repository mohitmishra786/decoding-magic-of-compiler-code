#include <stddef.h>
#include <stdint.h>
#ifndef ROUNDS
#define ROUNDS 1
#endif
#define TEXT(x) #x
#define UNROLL(n) _Pragma(TEXT(GCC unroll n))

// ANCHOR: translate
void translate(uint8_t *restrict out, const uint8_t *restrict in,
               size_t n, const uint8_t table[restrict 256])
{
    for (size_t i = 0; i < n; i++)
        out[i] = table[in[i]];
}
// ANCHOR_END: translate

// ANCHOR: four
void translate_four(uint8_t *restrict out, const uint8_t *restrict in,
                    size_t n, const uint8_t table[restrict 256])
{
#pragma GCC unroll 4
    for (size_t i = 0; i < n; i++)
        out[i] = table[in[i]];
}
// ANCHOR_END: four

// ANCHOR: eight
void translate_8(uint8_t *restrict out, const uint8_t *restrict in,
                 const uint8_t table[restrict 256])
{
    for (size_t i = 0; i < 8; i++)
        out[i] = table[in[i]];
}
// ANCHOR_END: eight

// ANCHOR: hash
uint32_t hash(const uint8_t *p, size_t n)
{
    uint32_t h = 0;
    for (size_t i = 0; i < n; i++)
        h = 31 * h + p[i];
    return h;
}
// ANCHOR_END: hash

// ANCHOR: groups
uint32_t hash_groups(const uint8_t *p, size_t n)
{
    uint32_t h = 0;
    size_t i = 0;
    for (; i + 4 <= n; i += 4)
        h = 31u * 31 * 31 * 31 * h + 31u * 31 * 31 * p[i]
            + 31u * 31 * p[i + 1] + 31u * p[i + 2] + p[i + 3];
    for (; i < n; i++)
        h = 31 * h + p[i];
    return h;
}
// ANCHOR_END: groups

/* The same loops, written out ROUNDS times, for the measurement. */
void translate_by(uint8_t *restrict out, const uint8_t *restrict in,
                  size_t n, const uint8_t table[restrict 256])
{
    UNROLL(ROUNDS)
    for (size_t i = 0; i < n; i++)
        out[i] = table[in[i]];
}

uint32_t hash_by(const uint8_t *p, size_t n)
{
    uint32_t h = 0;
    UNROLL(ROUNDS)
    for (size_t i = 0; i < n; i++)
        h = 31 * h + p[i];
    return h;
}
