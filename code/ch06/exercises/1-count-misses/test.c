#include "check.h"
#include "cachesim.h"
long misses_by_rows(int, int), misses_by_columns(int, int);

int main(void)
{
    static const int shapes[][2] = {{1000, 1000}, {1024, 1024}, {256, 1008}, {256, 1024}};
    for (int k = 0; k < 4; k++) {
        int rows = shapes[k][0], columns = shapes[k][1];
        cache_reset();
        for (int i = 0; i < rows; i++)
            for (int j = 0; j < columns; j++)
                cache_touch(4096 + 4 * ((uint64_t)i * (uint64_t)columns + (uint64_t)j));
        CHECK_SAME(misses_by_rows(rows, columns), cache_misses, k);
        cache_reset();
        for (int j = 0; j < columns; j++)
            for (int i = 0; i < rows; i++)
                cache_touch(4096 + 4 * ((uint64_t)i * (uint64_t)columns + (uint64_t)j));
        CHECK_SAME(misses_by_columns(rows, columns), cache_misses, k);
    }
    return 0;
}
