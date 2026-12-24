#include "check.h"
void triple(unsigned *, const unsigned *);

int main(void)
{
    static unsigned a[100], want[100];
    for (unsigned n = 0; n <= 100; n++) {
        for (unsigned i = 0; i < 100; i++) {
            a[i] = random_u32();
            want[i] = i < n ? a[i] * 3 : a[i];
        }
        triple(a, &n);
        CHECK_SAME(memcmp(a, want, sizeof a), 0, n);
    }
    return 0;
}
