#include "check.h"
int larger(int, int), either(int, const int *, const int *), value_or(const int *, int);

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        int a = (int)random_u32(), b = (int)random_u32();
        CHECK_SAME(larger(a, b), a < b ? b : a, i);
        CHECK_SAME(either(i & 1, &a, &b), i & 1 ? a : b, i);
        CHECK_SAME(value_or(i & 1 ? &a : 0, b), i & 1 ? a : b, i);
    }
    puts("ok");
}
