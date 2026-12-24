#include <limits.h>

// ANCHOR: next
int is_last(int x)
{
    return x + 1 < x;
}
// ANCHOR_END: next

// ANCHOR: fits
int fits(int used, int more, int size)
{
    int total = used + more;
    if (total < used)
        return 0;
    return total <= size;
}
// ANCHOR_END: fits

// ANCHOR: before
int fits_before(int used, int more, int size)
{
    return more <= size - used;
}
// ANCHOR_END: before

// ANCHOR: builtin
int fits_builtin(int used, int more, int size)
{
    int total;
    if (__builtin_add_overflow(used, more, &total))
        return 0;
    return total <= size;
}
// ANCHOR_END: builtin
