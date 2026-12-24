#include "check.h"
void run_gain(unsigned, unsigned *, int);

int main(void)
{
    unsigned a[100], want[100];
    for (int n = 0; n <= 100; n++) {
        unsigned factor = random_u32();
        for (int i = 0; i < 100; i++) {
            a[i] = random_u32();
            want[i] = i < n ? a[i] * factor : a[i];
        }
        run_gain(factor, a, n);
        CHECK_SAME(memcmp(a, want, sizeof a), 0, n);
    }
    return 0;
}
