#include "check.h"
int count_by_shift(uint32_t), count_by_clear(uint32_t), count_swar(uint32_t);
int count_builtin(uint32_t), ref_count_by_shift(uint32_t);
uint32_t count_by_clear_rs(uint32_t), count_ones_rs(uint32_t);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i);
        int want = ref_count_by_shift(x);
        CHECK_SAME(count_by_shift(x), want, x);
        CHECK_SAME(count_by_clear(x), want, x);
        CHECK_SAME(count_swar(x), want, x);
        CHECK_SAME(count_builtin(x), want, x);
        CHECK_SAME(count_by_clear_rs(x), want, x);
        CHECK_SAME(count_ones_rs(x), want, x);
    }
    puts("ok");
}
