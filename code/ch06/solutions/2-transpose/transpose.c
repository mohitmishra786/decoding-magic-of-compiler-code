/* Work in tiles. The rows are 2048 bytes apart, so neighbouring rows are 32
 * lines apart and only 2 of the 64 sets receive the lines of one column. They
 * hold 16 lines. A tile of 16 rows writes to 16 lines of the output, and these
 * fit. Outside the diagonal, input and output use different sets, and each line
 * is loaded once. That makes 2 * 512 * 512 / 16 = 32768 misses, and the tiles
 * on the diagonal add some more.
 *
 * Common wrong answer: a tile of 64, chosen because 64 x 64 numbers fit into
 * 32 KiB. The size of the cache is not the limit here, its 8 ways are. */
float get(int row, int column);
void put(int row, int column, float value);

enum { TILE = 16 };

void transpose(int n)
{
    for (int top = 0; top < n; top += TILE)
        for (int left = 0; left < n; left += TILE)
            for (int i = top; i < top + TILE; i++)
                for (int j = left; j < left + TILE; j++)
                    put(j, i, get(i, j));
}
