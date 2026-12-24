#include "check.h"
double median(const double *, int);

int main(void)
{
    double a[1000], copy[1000];
    for (int round = 0; round < 3000; round++) {
        int n = round < 1000 ? round + 1 : (int)(random_u32() % 1000) + 1;
        for (int i = 0; i < n; i++)
            a[i] = random_u32() % 500 + (random_u32() % 50 ? 0 : 100000);
        memcpy(copy, a, sizeof copy[0] * (size_t)n);
        double m = median(a, n);
        int below = 0, equal = 0;
        for (int i = 0; i < n; i++) {
            below += a[i] < m;
            equal += a[i] == m;
        }
        int middle = (n - 1) / 2;
        CHECK_SAME(below <= middle && middle < below + equal, 1, n);
        CHECK_SAME(memcmp(a, copy, sizeof a[0] * (size_t)n), 0, n);
    }
    return 0;
}
