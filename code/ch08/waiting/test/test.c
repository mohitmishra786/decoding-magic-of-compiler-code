#include "check.h"
#include <stdatomic.h>
void wait_plain(const int *), wait_volatile(const volatile int *);
void wait_atomic(const atomic_int *);
int twice_plain(const int *), twice_volatile(const volatile int *);

int main(void)
{
    int one = 1;
    atomic_int ready = 1;
    wait_plain(&one);
    wait_volatile(&one);
    wait_atomic(&ready);
    for (int i = -100; i < 100; i++) {
        CHECK_SAME(twice_plain(&i), 2 * i, i);
        CHECK_SAME(twice_volatile(&i), 2 * i, i);
    }
    puts("ok");
}
