#include "check.h"
int sum_to(int), ref_sum_to(int), sum_to_rs(int);

int main(void)
{
    for (int n = -5; n <= 65535; n += n < 300 ? 1 : 251) {
        CHECK_SAME(sum_to(n), ref_sum_to(n), n);
        CHECK_SAME(sum_to_rs(n), ref_sum_to(n), n);
    }
    CHECK_SAME(sum_to(65535), 2147450880, 65535);
    puts("ok");
}
