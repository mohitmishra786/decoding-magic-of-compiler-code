/* Round up to whole lines of 16 numbers, then make the number of lines odd.
 * Going down a column moves an odd number of lines at each row. An odd step
 * reaches all 64 sets before it repeats one, so 256 rows put 4 lines into each
 * set, and the set holds 8.
 *
 * Common wrong answer: add one number to the row. The rows then start 4 bytes
 * further each time, and 16 of them in a row still share a set. */
int row_length(int columns)
{
    int lines = (columns + 15) / 16;
    return (lines | 1) * 16;
}
