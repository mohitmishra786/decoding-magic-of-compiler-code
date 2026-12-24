#include "check.h"
void run_gain(unsigned, unsigned *, int), run_offset(unsigned, unsigned *, int);

int main(void)
{
    unsigned a[100], b[100];
    for (int n = 0; n <= 100; n++) {
        unsigned x = random_u32();
        for (int i = 0; i < 100; i++)
            a[i] = b[i] = random_u32();
        run_gain(x, a, n);
        for (int i = 0; i < 100; i++)
            CHECK_SAME(a[i], i < n ? b[i] * x : b[i], n);
        memcpy(a, b, sizeof a);
        run_offset(x, a, n);
        for (int i = 0; i < 100; i++)
            CHECK_SAME(a[i], i < n ? b[i] + x : b[i], n);
    }
    return 0;
}
