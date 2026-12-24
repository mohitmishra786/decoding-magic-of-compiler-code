/* row[i] is a number from memory, and Polly cannot know what it is. Its message
 * is that the array subscript is not affine. An affine index is a sum of loop
 * counters with constant factors. The rows of the grid are evenly spaced, so
 * i * N says the same thing, and N is a constant.
 *
 * Common wrong answer: const int row[N]. The values are still not visible. */
enum { N = 256 };
extern int grid[N * N], out[N * N];

void smooth(void)
{
    for (int i = 1; i < N - 1; i++)
        for (int j = 1; j < N - 1; j++)
            out[i * N + j] = grid[(i - 1) * N + j] + grid[(i + 1) * N + j];
}
