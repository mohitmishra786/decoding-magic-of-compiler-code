#include "check.h"
struct range { int low, high; };
int overlap(const struct range *, const struct range *);

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        struct range p, q;
        p.low = (int)(random_u32() % 20), p.high = p.low + (int)(random_u32() % 5);
        q.low = (int)(random_u32() % 20), q.high = q.low + (int)(random_u32() % 5);
        int want = 0;
        for (int x = p.low; x <= p.high; x++)
            want |= x >= q.low && x <= q.high;
        CHECK_SAME(overlap(&p, &q), want, i);
    }
    return 0;
}
