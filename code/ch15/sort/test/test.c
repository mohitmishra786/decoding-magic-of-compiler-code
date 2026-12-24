#include "check.h"
#include <stdbool.h>
void sort_c(int *, size_t), sort_lambda(int *, size_t), sort_rs(int *, size_t);
void sort_pointer(int *, size_t, bool (*)(int, int));
static bool less(int x, int y) { return x < y; }

int main(void)
{
    static int a[4][3000];
    for (int round = 0; round < 60; round++) {
        size_t n = random_u32() % 3000;
        long long sum = 0;
        for (size_t i = 0; i < n; i++) {
            int x = (int)random_u32() >> (round % 24);
            a[0][i] = a[1][i] = a[2][i] = a[3][i] = x;
            sum += x;
        }
        sort_c(a[0], n), sort_lambda(a[1], n), sort_pointer(a[2], n, less), sort_rs(a[3], n);
        for (size_t i = 0; i < n; i++) {
            sum -= a[0][i];
            CHECK_SAME(i == 0 || a[0][i - 1] <= a[0][i], 1, i);
            for (int k = 1; k < 4; k++)
                CHECK_SAME(a[k][i], a[0][i], i);
        }
        CHECK_SAME(sum, 0, round);
    }
    puts("ok");
}
