// ANCHOR: types
#include <stdatomic.h>

struct together { atomic_long n; };
struct apart { _Alignas(64) atomic_long n; };
// ANCHOR_END: types

// ANCHOR: count
void count_together(struct together *c, long rounds)
{
    for (long i = 0; i < rounds; i++)
        atomic_fetch_add_explicit(&c->n, 1, memory_order_relaxed);
}

void count_plain(long *n, long rounds)
{
    for (long i = 0; i < rounds; i++)
        *n += 1;
}
// ANCHOR_END: count

void count_apart(struct apart *c, long rounds)
{
    for (long i = 0; i < rounds; i++)
        atomic_fetch_add_explicit(&c->n, 1, memory_order_relaxed);
}
