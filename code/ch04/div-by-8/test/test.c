#include "check.h"
int div8(int), ref_div8(int), div8_known_positive(int);
int odd_by_one(int), odd_by_zero(int);
unsigned udiv8(unsigned), ref_udiv8(unsigned);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        unsigned u = check_input(i);
        CHECK_SAME(udiv8(u), ref_udiv8(u), u);
        CHECK_SAME(div8((int)u), ref_div8((int)u), (int)u);
        CHECK_SAME(odd_by_zero((int)u), u & 1, (int)u);
        CHECK_SAME(odd_by_one((int)u), (int)u >= 0 && (u & 1), (int)u);
        if ((int)u >= 0)
            CHECK_SAME(div8_known_positive((int)u), ref_div8((int)u), u);
    }
    puts("ok");
}
