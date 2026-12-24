#include "check.h"
typedef size_t keeper(int *restrict, const int *restrict, size_t);
keeper keep_if, keep_always, ref_keep_if, keep_rs;

int main(void)
{
    static keeper *const all[] = {keep_if, keep_always, keep_rs};
    static int a[200], out[200], want[200];
    for (size_t n = 0; n < 200; n++) {
        for (size_t i = 0; i < n; i++)
            a[i] = (int)(random_u32() % 7) - 3;
        size_t kept = ref_keep_if(want, a, n);
        for (int k = 0; k < 3; k++) {
            CHECK_SAME(all[k](out, a, n), kept, n);
            for (size_t i = 0; i < kept; i++)
                CHECK_SAME(out[i], want[i], n);
        }
    }
    puts("ok");
}
