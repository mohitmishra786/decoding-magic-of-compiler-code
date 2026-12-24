// ANCHOR: wait
#include <stdatomic.h>

void wait_plain(const int *ready)
{
    while (!*ready)
        ;
}

void wait_volatile(const volatile int *ready)
{
    while (!*ready)
        ;
}

void wait_atomic(const atomic_int *ready)
{
    while (!atomic_load_explicit(ready, memory_order_acquire))
        ;
}
// ANCHOR_END: wait

// ANCHOR: twice
int twice_plain(const int *p)
{
    return *p + *p;
}

int twice_volatile(const volatile int *p)
{
    return *p + *p;
}
// ANCHOR_END: twice
