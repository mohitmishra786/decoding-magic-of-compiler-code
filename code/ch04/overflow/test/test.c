#include "check.h"
int twice_half(int), twice_half_rs(int), twice_half_unchecked_rs(int);
unsigned utwice_half(unsigned), ref_utwice_half(unsigned);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t u = check_input(i);
        int x = (int)u, small = x / 2;
        CHECK_SAME(utwice_half(u), ref_utwice_half(u), u);
        /* Without overflow every version returns its argument. */
        CHECK_SAME(twice_half(small), small, small);
        CHECK_SAME(twice_half_rs(small), small, small);
        CHECK_SAME(twice_half_unchecked_rs(small), small, small);
        /* Rust defines the overflowing case in a release build: it wraps. */
        CHECK_SAME(twice_half_rs(x), (int)(u * 2) / 2, x);
    }
    puts("ok");
}
