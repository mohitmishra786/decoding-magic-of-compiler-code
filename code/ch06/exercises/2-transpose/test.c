#include "check.h"
#include "cachesim.h"
enum { N = 512 };
static float in[N][N], out[N][N];

float get(int row, int column)
{
    cache_touch(4 * ((uint64_t)row * N + (uint64_t)column));
    return in[row][column];
}

void put(int row, int column, float value)
{
    cache_touch((1u << 24) + 4 * ((uint64_t)row * N + (uint64_t)column));
    out[row][column] = value;
}

void transpose(int);

int main(void)
{
    for (int i = 0; i < N * N; i++)
        in[i / N][i % N] = (float)i;
    transpose(N);
    for (int i = 0; i < N; i++)
        for (int j = 0; j < N; j++)
            CHECK_SAME(out[j][i], in[i][j], i);
    if (cache_misses >= 60000) {
        printf("%ld misses\n", cache_misses);
        return 1;
    }
    return 0;
}
