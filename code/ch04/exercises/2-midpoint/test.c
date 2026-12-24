#include "check.h"
int midpoint(int, int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int a = (int)(check_input(i) >> 1), b = (int)(check_input(i) >> 1);
        int lo = a < b ? a : b, hi = a < b ? b : a;
        CHECK_SAME(midpoint(lo, hi), ((long long)lo + hi) / 2, lo);
    }
    CHECK_SAME(midpoint(INT_MAX - 1, INT_MAX), INT_MAX - 1, INT_MAX);
    CHECK_SAME(midpoint(0, INT_MAX), INT_MAX / 2, 0);
    return 0;
}
