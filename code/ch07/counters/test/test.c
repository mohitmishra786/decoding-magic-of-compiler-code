#include "check.h"
#include <stdatomic.h>
struct together { atomic_long n; };
struct apart { _Alignas(64) atomic_long n; };
void count_together(struct together *, long), count_apart(struct apart *, long);
void count_plain(long *, long);
size_t counter_size_rs(_Bool);

int main(void)
{
    struct together t = {5};
    struct apart a = {5};
    long p = 5;
    count_together(&t, 1000);
    count_apart(&a, 1000);
    count_plain(&p, 1000);
    CHECK_SAME(t.n, 1005, 0);
    CHECK_SAME(a.n, 1005, 0);
    CHECK_SAME(p, 1005, 0);
    CHECK_SAME(sizeof(struct together[4]), 32, 0);
    CHECK_SAME(sizeof(struct apart[4]), 256, 0);
    CHECK_SAME(counter_size_rs(0), 32, 0);
    CHECK_SAME(counter_size_rs(1), 256, 0);
    puts("ok");
}
