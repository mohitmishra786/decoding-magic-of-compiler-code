#include "check.h"
#include "cachesim.h"
int row_length(int);

int main(void)
{
    enum { ROWS = 256 };
    static const int widths[] = {500, 512, 1000, 1008, 1024, 1500, 2047, 2048, 3072, 4096};
    for (int k = 0; k < 10; k++) {
        int columns = widths[k], length = row_length(columns);
        CHECK_SAME(length >= columns && length <= columns + 32, 1, columns);
        cache_reset();
        for (int j = 0; j < columns; j++)
            for (int i = 0; i < ROWS; i++)
                cache_touch(4 * ((uint64_t)i * (uint64_t)length + (uint64_t)j));
        if (cache_misses > (long)ROWS * columns / 8) {
            printf("%d columns: %ld misses for %ld numbers\n", columns, cache_misses, (long)ROWS * columns);
            return 1;
        }
    }
    return 0;
}
