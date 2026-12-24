// ANCHOR: pair
enum { N = 1024 };

unsigned sum_rows(const unsigned a[N][N])
{
    unsigned sum = 0;
    for (int row = 0; row < N; row++)
        for (int column = 0; column < N; column++)
            sum += a[row][column];
    return sum;
}

unsigned sum_columns(const unsigned a[N][N])
{
    unsigned sum = 0;
    for (int column = 0; column < N; column++)
        for (int row = 0; row < N; row++)
            sum += a[row][column];
    return sum;
}
// ANCHOR_END: pair

// ANCHOR: float
float sum_columns_f(const float a[N][N])
{
    float sum = 0;
    for (int column = 0; column < N; column++)
        for (int row = 0; row < N; row++)
            sum += a[row][column];
    return sum;
}
// ANCHOR_END: float
