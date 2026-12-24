/* When an int meets an unsigned of the same size, C converts the int to
 * unsigned (C17, 6.3.1.8). -1 becomes 4294967295, which is below no limit.
 * A negative x is below every unsigned limit, so test for it first. After
 * that the conversion keeps the value.
 *
 * Common wrong answer: x < (int)limit. It compiles without a warning and is
 * wrong for limits from 2147483648 on. */
int is_below(int x, unsigned limit)
{
    return x < 0 || (unsigned)x < limit;
}
