#include "check.h"
size_t split(int *, size_t, int);

int main(void)
{
    static int a[101];
    for (int round = 0; round < 5000; round++) {
        size_t n = random_u32() % 101, want = 0;
        int pivot = (int)(random_u32() % 21) - 10, last = a[n];
        long long sum = 0, squares = 0;
        for (size_t i = 0; i < n; i++) {
            a[i] = (int)(random_u32() % 21) - 10;
            want += a[i] < pivot;
            sum += a[i];
            squares += a[i] * a[i] * (a[i] + 11);
        }
        size_t below = split(a, n, pivot);
        CHECK_SAME(below, want, round);
        for (size_t i = 0; i < n; i++) {
            CHECK_SAME(a[i] < pivot, i < below, round);
            sum -= a[i];
            squares -= a[i] * a[i] * (a[i] + 11);
        }
        CHECK_SAME(sum, 0, round);
        CHECK_SAME(squares, 0, round);
        CHECK_SAME(a[n], last, round);
    }
    return 0;
}
