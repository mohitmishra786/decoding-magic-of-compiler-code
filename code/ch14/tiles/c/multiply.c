// ANCHOR: multiply
enum { N = 512 };
extern double a[N][N], b[N][N], c[N][N];

void multiply(void)
{
    for (int i = 0; i < N; i++)
        for (int j = 0; j < N; j++)
            for (int k = 0; k < N; k++)
                c[i][j] += a[i][k] * b[k][j];
}
// ANCHOR_END: multiply
