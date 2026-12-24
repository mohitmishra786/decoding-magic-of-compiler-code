#include "check.h"
typedef void work(float *, const float *, int);
work halve, running, ref_halve, ref_running;

int main(void)
{
    static float in[3000], out[3000], want[3000];
    static const int sizes[] = {0, 1, 2, 7, 100, 999, 3000};
    for (int i = 0; i < 3000; i++)
        in[i] = (float)(random_u32() % 1000);
    for (int k = 0; k < 7; k++) {
        halve(out, in, sizes[k]);
        ref_halve(want, in, sizes[k]);
        CHECK_SAME(memcmp(out, want, sizeof out), 0, k);
        running(out, in, sizes[k]);
        ref_running(want, in, sizes[k]);
        CHECK_SAME(memcmp(out, want, sizeof out), 0, k);
    }
    puts("ok");
}
