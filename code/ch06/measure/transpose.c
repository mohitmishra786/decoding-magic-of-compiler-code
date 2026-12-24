/* Transposition with square tiles of several sizes. A tile of n is the plain
 * double loop. */
#include "../../common/bench.h"

static float *in, *out;
static int n, tile;

// ANCHOR: transpose
static void transpose(void *unused)
{
    (void)unused;
    for (int top = 0; top < n; top += tile)
        for (int left = 0; left < n; left += tile)
            for (int i = top; i < top + tile && i < n; i++)
                for (int j = left; j < left + tile && j < n; j++)
                    out[j * n + i] = in[i * n + j];
}
// ANCHOR_END: transpose

int main(void)
{
    static const int sizes[] = {64, 4000, 4096}, tiles[] = {8, 16, 32, 64, 256, 4096};
    in = aligned_alloc(4096, sizeof *in * 4096 * 4096);
    out = aligned_alloc(4096, sizeof *out * 4096 * 4096);
    for (int i = 0; i < 4096 * 4096; i++)
        in[i] = (float)i, out[i] = 0;
    bench_header();
    for (int s = 0; s < 3; s++)
        for (int t = 0; t < 6; t++) {
            char name[40];
            n = sizes[s], tile = tiles[t];
            if (n == 64 && tile > 64)
                continue;
            snprintf(name, sizeof name, "n = %d, tile %d", n, tile < n ? tile : n);
            bench(name, transpose, 0, (double)n * n);
        }
}
