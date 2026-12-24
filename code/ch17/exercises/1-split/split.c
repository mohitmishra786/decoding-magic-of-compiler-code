/* Exercise 1: split() moves the elements below the pivot to the front and returns
 * how many there are. Quicksort does this at every level, and for random data every
 * second guess of the jump is wrong. Write the loop so that no jump depends on the
 * data. The order inside of the two parts does not matter. */
#include <stddef.h>

size_t split(int *a, size_t n, int pivot)
{
    size_t below = 0;
    for (size_t i = 0; i < n; i++) {
        if (a[i] < pivot) {
            int t = a[i];
            a[i] = a[below];
            a[below] = t;
            below++;
        }
    }
    return below;
}
