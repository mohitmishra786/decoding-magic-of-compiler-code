// ANCHOR: size
enum { N = 512, TILE = 64 };
// ANCHOR_END: size

// ANCHOR: dot
void multiply_dot(float c[restrict N][N], const float a[N][N],
                  const float b[N][N])
{
    for (int i = 0; i < N; i++)
        for (int j = 0; j < N; j++) {
            float sum = 0;
            for (int k = 0; k < N; k++)
                sum += a[i][k] * b[k][j];
            c[i][j] = sum;
        }
}
// ANCHOR_END: dot

// ANCHOR: rows
void multiply_rows(float c[restrict N][N], const float a[N][N],
                   const float b[N][N])
{
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++)
            c[i][j] = 0;
        for (int k = 0; k < N; k++)
            for (int j = 0; j < N; j++)
                c[i][j] += a[i][k] * b[k][j];
    }
}
// ANCHOR_END: rows

// ANCHOR: tiled
void multiply_tiled(float c[restrict N][N], const float a[N][N],
                    const float b[N][N])
{
    for (int i = 0; i < N; i++)
        for (int j = 0; j < N; j++)
            c[i][j] = 0;
    for (int block = 0; block < N; block += TILE)
        for (int i = 0; i < N; i++)
            for (int k = block; k < block + TILE; k++)
                for (int j = 0; j < N; j++)
                    c[i][j] += a[i][k] * b[k][j];
}
// ANCHOR_END: tiled

// ANCHOR: update
void multiply_update(float c[restrict N][N], const float a[N][N],
                     const float b[N][N])
{
    for (int i = 0; i < N; i++)
        for (int j = 0; j < N; j++)
            for (int k = 0; k < N; k++)
                c[i][j] += a[i][k] * b[k][j];
}
// ANCHOR_END: update
