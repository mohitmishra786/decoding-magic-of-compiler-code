/* The first eight digits have to move by eight places, and fast() multiplies
 * by a number with seven zeros. This shows only when the loop runs twice, so
 * from 16 digits on. No uint32_t has more than ten.
 * Test at the borders of each loop: 7, 8, 9, 15, 16 and 17 digits. */
const char *input(void)
{
    return "1000000000000000";
}
