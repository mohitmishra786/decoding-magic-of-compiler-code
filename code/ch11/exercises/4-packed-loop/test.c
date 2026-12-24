#include "check.h"
size_t bytes(void);
void set(int, char, uint32_t);
char kind_of(int);
uint32_t total(int);

int main(void)
{
    uint32_t want = 0;
    for (int i = 0; i < 1000; i++) {
        CHECK_SAME(total(i), want, i);
        uint32_t cents = random_u32();
        set(i, (char)(i % 100), cents);
        CHECK_SAME(kind_of(i), i % 100, i);
        want += cents;
    }
    CHECK_SAME(total(1000), want, 1000);
    CHECK_SAME(bytes(), 5000, 0);
    return 0;
}
