#include <stdbool.h>

// ANCHOR: checked
bool checked_add(long a, long b, long *sum)
{
    return !__builtin_add_overflow(a, b, sum);
}

bool checked_triple(long a, long *result)
{
    return !__builtin_mul_overflow(a, 3, result)
        && !__builtin_add_overflow(*result, 1, result);
}
// ANCHOR_END: checked
