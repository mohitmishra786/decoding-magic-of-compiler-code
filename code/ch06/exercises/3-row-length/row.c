/* Exercise 3: a program walks down the columns of a matrix with 256 rows. When
 * the number of columns is 1024 or 2048, every access misses in the
 * first-level cache. Choose how many 4-byte numbers to reserve for each row, so
 * that the walk causes at most one miss for 8 numbers. A row may have at most
 * 32 numbers more than it needs. */
int row_length(int columns)
{
    return columns;
}
