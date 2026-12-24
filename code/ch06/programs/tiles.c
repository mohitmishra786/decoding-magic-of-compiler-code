/* A tiled transposition that forgets the edge of the matrix. */
#include <stdio.h>
#include <stdlib.h>

enum { TILE = 16 };

// ANCHOR: tiles
void transpose(float *out, const float *in, int n)
{
    for (int top = 0; top < n; top += TILE)
        for (int left = 0; left < n; left += TILE)
            for (int i = top; i < top + TILE; i++)
                for (int j = left; j < left + TILE; j++)
                    out[j * n + i] = in[i * n + j];
}
// ANCHOR_END: tiles

int main(int argc, char **argv)
{
    int n = argc > 1 ? atoi(argv[1]) : 32, wrong = 0;
    size_t bytes = (size_t)n * (size_t)n * sizeof(float);
    float *in = malloc(bytes), *out = malloc(bytes);
    for (int i = 0; i < n * n; i++)
        in[i] = (float)i, out[i] = 0;
    transpose(out, in, n);
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++)
            wrong += out[j * n + i] != in[i * n + j];
    printf("n = %d, wrong %d\n", n, wrong);
    free(in);
    free(out);
}
