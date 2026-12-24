#include <stddef.h>

// ANCHOR: if
size_t keep_if(int *restrict out, const int *restrict a, size_t n)
{
    size_t kept = 0;
    for (size_t i = 0; i < n; i++)
        if (a[i] > 0)
            out[kept++] = a[i];
    return kept;
}
// ANCHOR_END: if

// ANCHOR: always
size_t keep_always(int *restrict out, const int *restrict a, size_t n)
{
    size_t kept = 0;
    for (size_t i = 0; i < n; i++) {
        out[kept] = a[i];
        kept += a[i] > 0;
    }
    return kept;
}
// ANCHOR_END: always
