#include "check.h"
void run(const void *, unsigned *, int);
void *new_gain(unsigned), *new_mask(unsigned);
void drop(void *);

int main(void)
{
    unsigned a[100], b[100];
    for (int n = 0; n <= 100; n++) {
        unsigned x = random_u32();
        void *gain = new_gain(x), *mask = new_mask(x);
        for (int i = 0; i < 100; i++)
            a[i] = b[i] = random_u32();
        run(gain, a, n);
        for (int i = 0; i < 100; i++)
            CHECK_SAME(a[i], i < n ? b[i] * x : b[i], n);
        memcpy(a, b, sizeof a);
        run(mask, a, n);
        for (int i = 0; i < 100; i++)
            CHECK_SAME(a[i], i < n ? b[i] ^ x : b[i], n);
        drop(gain);
        drop(mask);
    }
    return 0;
}
