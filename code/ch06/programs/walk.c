/* Walk over a square matrix once, for Cachegrind.
 * usage: walk rows|columns n */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char **argv)
{
    if (argc < 3)
        return 1;
    int n = atoi(argv[2]), by_rows = strcmp(argv[1], "rows") == 0;
    unsigned *a = aligned_alloc(4096, (size_t)n * (size_t)n * sizeof *a / 4096 * 4096 + 4096);
    unsigned sum = 0;
    // ANCHOR: walk
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++)
            sum += by_rows ? a[i * n + j] : a[j * n + i];
    // ANCHOR_END: walk
    free(a);
    return sum == 1;
}
