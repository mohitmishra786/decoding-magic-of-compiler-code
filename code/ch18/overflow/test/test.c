#include "check.h"
int is_last(int), fits(int, int, int), fits_before(int, int, int), fits_builtin(int, int, int);
_Bool is_last_rs(int), fits_rs(int, int, int);

int main(void)
{
    for (int i = 0; i < 1000000; i++) {
        int x = (int)(random_u32() >> 1), size = (int)(random_u32() >> 1);
        int used = (int)(random_u32() % ((unsigned)size + 1)), more = (int)(random_u32() >> 1);
        int want = (long long)used + more <= size;
        if (x < INT_MAX) {
            CHECK_SAME(is_last(x), 0, x);
            CHECK_SAME(is_last_rs(x), 0, x);
        }
        if (more <= INT_MAX - used) /* the sum has a meaning in C */
            CHECK_SAME(fits(used, more, size), want, more);
        CHECK_SAME(fits_before(used, more, size), want, more);
        CHECK_SAME(fits_builtin(used, more, size), want, more);
        CHECK_SAME(fits_rs(used, more, size), want, more);
    }
    puts("ok");
}
