/* Small whole numbers, so that the float sums are exact. */
#include "check.h"
enum { N = 1024 };
unsigned sum_rows(const unsigned a[N][N]), sum_columns(const unsigned a[N][N]);
float sum_columns_f(const float a[N][N]);
float column_rs(_Bool, const float *, size_t, size_t, size_t);

int main(void)
{
    static unsigned a[N][N];
    static float f[N][N], small[30][40];
    unsigned want = 0;
    for (int i = 0; i < N * N; i++) {
        a[i / N][i % N] = random_u32() % 16;
        f[i / N][i % N] = (float)a[i / N][i % N];
        want += a[i / N][i % N];
    }
    CHECK_SAME(sum_rows(a), want, 0);
    CHECK_SAME(sum_columns(a), want, 0);
    CHECK_SAME(sum_columns_f(f), want, 0);
    for (int column = 0; column < 40; column++) {
        int sum = 0;
        for (int row = 0; row < 30; row++)
            sum += (int)(small[row][column] = (float)(random_u32() % 100));
        CHECK_SAME(column_rs(0, small[0], 30, 40, (size_t)column), sum, column);
        CHECK_SAME(column_rs(1, small[0], 30, 40, (size_t)column), sum, column);
    }
    puts("ok");
}
