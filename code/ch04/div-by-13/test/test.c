#include "check.h"
int div13(int), ref_div13(int), div13_by_hand(int), div13_rs(int);
int mod13(int), ref_mod13(int);
int div_any(int, int), ref_div_any(int, int), div_any_rs(int, int);
uint32_t udiv13(uint32_t), ref_udiv13(uint32_t);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t u = check_input(i);
        int x = (int)u, d = (int)check_input(i);
        CHECK_SAME(div13(x), ref_div_any(x, 13), x);
        CHECK_SAME(div13_by_hand(x), ref_div_any(x, 13), x);
        CHECK_SAME(div13_rs(x), ref_div_any(x, 13), x);
        CHECK_SAME(mod13(x), x - 13 * ref_div_any(x, 13), x);
        CHECK_SAME(udiv13(u), ref_udiv13(u), u);
        if (d != 0 && !(x == INT_MIN && d == -1)) {
            CHECK_SAME(div_any(x, d), ref_div_any(x, d), x);
            CHECK_SAME(div_any_rs(x, d), ref_div_any(x, d), x);
        }
    }
    puts("ok");
}
