#include "check.h"
unsigned halfway(unsigned x, unsigned y) { return x / 2 + y / 2 + (x & y & 1); }
void blend(unsigned *restrict, const unsigned *restrict, int);

int main(void)
{
    unsigned a[100], b[100], want[100];
    for (int n = 0; n <= 100; n++) {
        for (int i = 0; i < 100; i++) {
            a[i] = random_u32();
            b[i] = random_u32();
            want[i] = i < n ? (unsigned)(((uint64_t)a[i] + b[i]) / 2) : a[i];
        }
        blend(a, b, n);
        CHECK_SAME(memcmp(a, want, sizeof a), 0, n);
    }
    return 0;
}
