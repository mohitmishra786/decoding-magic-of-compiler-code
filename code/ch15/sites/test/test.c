#include "check.h"
unsigned calls_shared(unsigned), calls_copied(unsigned), ref_calls_shared(unsigned);

int main(void)
{
    for (int i = 0; i < 2000; i++) {
        unsigned x = check_input(i), want = ref_calls_shared(x);
        CHECK_SAME(calls_shared(x), want, x);
        CHECK_SAME(calls_copied(x), want, x);
    }
    puts("ok");
}
