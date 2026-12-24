#include "check.h"
int days(int), ref_days(int), days_rs(int), is_space(int), ref_is_space(int);

int main(void)
{
    for (int i = -1000; i < 1000; i++) {
        CHECK_SAME(days(i), ref_days(i), i);
        CHECK_SAME(days_rs(i), ref_days(i), i);
        CHECK_SAME(is_space(i), ref_is_space(i), i);
    }
    for (int i = 0; i < CHECK_EDGES + 100000; i++) {
        int x = (int)check_input(i);
        CHECK_SAME(days(x), ref_days(x), x);
        CHECK_SAME(days_rs(x), ref_days(x), x);
        CHECK_SAME(is_space(x), ref_is_space(x), x);
    }
    puts("ok");
}
