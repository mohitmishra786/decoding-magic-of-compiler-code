#include "check.h"
size_t count_missing(const double *, size_t);

int main(void)
{
    static uint64_t words[200];
    static double a[200];
    for (int round = 0; round < 2000; round++) {
        size_t n = random_u32() % 200, want = 0;
        for (size_t i = 0; i < n; i++) {
            switch (random_u32() % 6) {
            case 0: words[i] = 0x7FF8000000000000; want++; break;
            case 1: words[i] = 0xFFF8000000000001; want++; break;
            case 2: words[i] = 0x7FF0000000000000; break; /* infinite */
            case 3: words[i] = 0xFFF0000000000000; break;
            case 4: words[i] = 0; break;
            default: words[i] = 0x3FF0000000000000 + random_u32();
            }
        }
        memcpy(a, words, sizeof a);
        CHECK_SAME(count_missing(a, n), want, n);
    }
    return 0;
}
