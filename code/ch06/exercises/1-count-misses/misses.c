/* Exercise 1: a matrix of 4-byte numbers starts at a multiple of 4096 bytes.
 * It has `rows` rows of `columns` numbers, stored row after row. The cache is
 * empty at the start. It holds 32 KiB in 64 sets of 8 lines, and a line has 64
 * bytes. How many misses does one walk over the whole matrix cause?
 *
 * The test uses these shapes: 1000 x 1000, 1024 x 1024, 256 x 1008 and
 * 256 x 1024. Return the four answers for each order. Do not simulate. */
long misses_by_rows(int rows, int columns)
{
    return (long)rows * columns;
}

long misses_by_columns(int rows, int columns)
{
    return (long)rows * columns;
}
