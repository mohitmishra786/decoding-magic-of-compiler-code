#include "check.h"
unsigned brighter_there(unsigned x) { return x + x / 4; }
unsigned weight(unsigned key) { return key * 3 + 1; }
static int calls;
unsigned weight_unknown(unsigned key) { calls++; return key * 3 + 1; }
void adjust_here(unsigned *, int), adjust_there(unsigned *, int);
unsigned weigh(const unsigned *, int, unsigned), weigh_unknown(const unsigned *, int, unsigned);

int main(void)
{
    unsigned a[100], b[100];
    for (int n = 0; n <= 100; n++) {
        unsigned key = random_u32(), want = 0;
        for (int i = 0; i < 100; i++)
            a[i] = b[i] = random_u32();
        adjust_here(a, n);
        adjust_there(b, n);
        CHECK_SAME(memcmp(a, b, sizeof a), 0, n);
        for (int i = 0; i < n; i++)
            want += a[i] * (key * 3 + 1);
        calls = 0;
        CHECK_SAME(weigh(a, n, key), want, n);
        CHECK_SAME(weigh_unknown(a, n, key), want, n);
        CHECK_SAME(calls, n, n);
    }
    puts("ok");
}
