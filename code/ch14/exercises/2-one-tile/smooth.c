/* Exercise 2: Polly reports that it cannot describe this loop nest. One detail
 * stops it. Change that detail, and keep the result. row[i] holds i * N. */
enum { N = 256 };
extern int grid[N * N], out[N * N];
extern int row[N];

void smooth(void)
{
    for (int i = 1; i < N - 1; i++)
        for (int j = 1; j < N - 1; j++)
            out[row[i] + j] = grid[row[i - 1] + j] + grid[row[i + 1] + j];
}
