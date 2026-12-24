#include "check.h"
#include <math.h>
enum { N = 512 };
double a[N][N], b[N][N], c[N][N];
static double want[N][N];
void multiply(void);

int main(void)
{
    for (int i = 0; i < N; i++)
        for (int j = 0; j < N; j++) {
            a[i][j] = random_u32() % 16;
            b[i][j] = random_u32() % 16;
        }
    for (int i = 0; i < N; i++)
        for (int k = 0; k < N; k++)
            for (int j = 0; j < N; j++)
                want[i][j] += a[i][k] * b[k][j];
    multiply();
    for (int i = 0; i < N; i++)
        for (int j = 0; j < N; j++)
            CHECK_SAME(c[i][j], want[i][j], i);
    puts("ok");
}
