#include "check.h"
void fill_masked(unsigned *, const unsigned *, unsigned, int);

int main(void)
{
    static unsigned a[100], mask[100], want[100];
    for (int n = 0; n <= 100; n++) {
        unsigned value = random_u32();
        for (int i = 0; i < 100; i++) {
            a[i] = random_u32();
            mask[i] = random_u32() % 3;
            want[i] = i < n && mask[i] ? value : a[i];
        }
        fill_masked(a, mask, value, n);
        CHECK_SAME(memcmp(a, want, sizeof a), 0, n);
    }
    return 0;
}
