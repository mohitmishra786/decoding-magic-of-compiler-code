/* The swap happens every time, and only the count depends on the comparison. If a[i] is
 * not below the pivot, the swap puts it at position below, and the next round takes it
 * from there again. Nothing is lost, because below stays where it is.
 *
 * Common wrong answer: a ?: for each of the two stores. It may compile to two
 * selections, and nothing in C promises that.
 *
 * With sorted input the version with the jump is the faster one, since every guess
 * is right and it writes less. */
#include <stddef.h>

size_t split(int *a, size_t n, int pivot)
{
    size_t below = 0;
    for (size_t i = 0; i < n; i++) {
        int t = a[i];
        a[i] = a[below];
        a[below] = t;
        below += t < pivot;
    }
    return below;
}
