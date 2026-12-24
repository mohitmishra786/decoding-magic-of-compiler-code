#include "check.h"
int times5_plus7(int), ref_times5_plus7(int);
int two_products(int, int), ref_two_products(int, int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        /* Keep the products inside int: signed overflow is undefined. */
        int x = (int)check_input(i) / 32, y = (int)check_input(i) / 32;
        CHECK_SAME(times5_plus7(x), ref_times5_plus7(x), x);
        CHECK_SAME(two_products(x, y), ref_two_products(x, y), x);
    }
    CHECK_SAME(two_products(2, 10), 91, 2);
    puts("ok");
}
