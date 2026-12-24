#include "check.h"
uint64_t low_bits(unsigned);

int main(void)
{
    uint64_t want = 0;
    for (unsigned n = 0; n <= 64; n++, want = 2 * want + 1)
        CHECK_SAME(low_bits(n), want, n);
    return 0;
}
