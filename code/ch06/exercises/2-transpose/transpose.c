/* Exercise 2: transpose a matrix of 512 x 512 numbers. get() and put() read
 * and write one element and count the misses in a model of the first-level
 * cache. This version causes more than 270,000. Stay below 60,000. */
float get(int row, int column);               /* in[row][column] */
void put(int row, int column, float value);   /* out[row][column] = value */

void transpose(int n)
{
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++)
            put(j, i, get(i, j));
}
