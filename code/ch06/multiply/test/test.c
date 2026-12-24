/* Whole numbers small enough that every sum is exact in a float. */
#include "check.h"
enum { N = 512 };
typedef void multiply(float c[restrict N][N], const float a[N][N], const float b[N][N]);
multiply multiply_dot, multiply_rows, multiply_tiled, multiply_update;

int main(void)
{
    static float a[N][N], b[N][N], c[N][N];
    static int want[N][N];
    for (int i = 0; i < N * N; i++) {
        a[i / N][i % N] = (float)(random_u32() % 64);
        b[i / N][i % N] = (float)(random_u32() % 64);
    }
    for (int i = 0; i < N; i++)
        for (int k = 0; k < N; k++)
            for (int j = 0; j < N; j++)
                want[i][j] += (int)a[i][k] * (int)b[k][j];
    multiply *all[] = {multiply_dot, multiply_rows, multiply_tiled, multiply_update};
    for (int m = 0; m < 4; m++) {
        memset(c, 0, sizeof c);
        all[m](c, a, b);
        for (int i = 0; i < N * N; i++)
            CHECK_SAME(c[i / N][i % N], want[i / N][i % N], i);
    }
    puts("ok");
}
