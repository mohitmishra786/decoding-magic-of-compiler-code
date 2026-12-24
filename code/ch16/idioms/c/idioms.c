#include <stddef.h>

// ANCHOR: clear
void clear(int *a, size_t n)
{
    for (size_t i = 0; i < n; i++)
        a[i] = 0;
}
// ANCHOR_END: clear

void minus_ones(int *a, size_t n)
{
    for (size_t i = 0; i < n; i++)
        a[i] = -1;
}

// ANCHOR: others
void ones(int *a, size_t n)
{
    for (size_t i = 0; i < n; i++)
        a[i] = 1;
}

void copy(int *restrict a, const int *restrict b, size_t n)
{
    for (size_t i = 0; i < n; i++)
        a[i] = b[i];
}

void move_down(int *a, size_t n)
{
    for (size_t i = 0; i + 1 < n; i++)
        a[i] = a[i + 1];
}

size_t length(const char *s)
{
    size_t n = 0;
    while (s[n])
        n++;
    return n;
}
// ANCHOR_END: others
