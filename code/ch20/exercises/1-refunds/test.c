#include "check.h"
long total(const char *, const char *);

int main(void)
{
    static char text[9000];
    for (int round = 0; round < 3000; round++) {
        int size = 0;
        long want = 0;
        for (int i = 0; i < 1 + round % 200; i++) {
            int cents = (int)(random_u32() % 1000000) - 500000;
            want += cents;
            size += snprintf(text + size, sizeof text - (size_t)size, "%d,%d,%d,%d\n", i, (int)(random_u32() % 9999), cents, i % 20);
        }
        CHECK_SAME(total(text, text + size), want, round);
    }
    return 0;
}
