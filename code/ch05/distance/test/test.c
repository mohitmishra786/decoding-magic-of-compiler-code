#include "check.h"
typedef void work(unsigned *, int);
work add_1_back, add_8_back, add_next, ref_add_1_back, ref_add_8_back, ref_add_next;

int main(void)
{
    work *got[] = {add_1_back, add_8_back, add_next};
    work *want[] = {ref_add_1_back, ref_add_8_back, ref_add_next};
    static unsigned a[200], b[200];
    for (int k = 0; k < 3; k++)
        for (int n = 1; n <= 200; n++) {
            for (int i = 0; i < 200; i++)
                a[i] = b[i] = random_u32();
            got[k](a, n);
            want[k](b, n);
            CHECK_SAME(memcmp(a, b, sizeof a), 0, n);
        }
    puts("ok");
}
