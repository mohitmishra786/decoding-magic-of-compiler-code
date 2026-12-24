/* By rows: 16 numbers share a line, so there is one miss for 16 numbers.
 *
 * By columns: one column touches `rows` different lines. If all of them stay in
 * the cache until the next column, the next 15 columns find them there.
 *   1000 and 1024 rows: more lines than the 512 that the cache holds. Every
 *       access misses.
 *   256 rows of 1008 numbers: rows are 63 lines apart. The 256 lines spread
 *       over all sets, 4 to a set, and they stay.
 *   256 rows of 1024 numbers: rows are 4096 bytes apart, which is 64 lines.
 *       All 256 lines fall into the same set. It holds 8, so every access
 *       misses although 7/8 of the cache is unused.
 *
 * Common wrong answer: 256 * 1024 / 16 for the last case, because 256 lines
 * are only half of the cache. */
long misses_by_rows(int rows, int columns)
{
    return ((long)rows * columns + 15) / 16;
}

long misses_by_columns(int rows, int columns)
{
    if (rows <= 512 && columns % 1024 != 0)
        return misses_by_rows(rows, columns);
    return (long)rows * columns;
}
