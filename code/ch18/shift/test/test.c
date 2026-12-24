#include "check.h"
unsigned bit(unsigned), bit_rs(unsigned);

int main(void)
{
    unsigned want = 1;
    for (unsigned n = 0; n < 32; n++, want *= 2) {
        CHECK_SAME(bit(n), want, n);
        CHECK_SAME(bit_rs(n), want, n);
    }
    CHECK_SAME(bit_rs(32), 0, 32);
    puts("ok");
}
