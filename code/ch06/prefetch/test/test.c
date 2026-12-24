#include "check.h"
typedef unsigned picked(const unsigned *, const unsigned *, int);
picked sum_picked, sum_prefetched;
unsigned follow(const unsigned *, unsigned, int);

int main(void)
{
    static unsigned a[1000], pick[1000];
    unsigned want = 0;
    for (int i = 0; i < 1000; i++)
        a[i] = random_u32(), pick[i] = random_u32() % 1000;
    for (int n = 0; n <= 1000; n++) {
        CHECK_SAME(sum_picked(a, pick, n), want, n);
        CHECK_SAME(sum_prefetched(a, pick, n), want, n);
        if (n < 1000)
            want += a[pick[n]];
    }
    unsigned at = 5;
    for (int n = 0; n <= 1000; n++) {
        CHECK_SAME(follow(pick, 5, n), at, n);
        at = pick[at];
    }
    puts("ok");
}
