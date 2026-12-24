#include "check.h"
void scale(float *, float, int), scale_serial(float *, float, int);

int main(void)
{
    static float a[500], b[500];
    for (int n = 0; n <= 500; n++) {
        for (int i = 0; i < 500; i++)
            a[i] = b[i] = (float)(random_u32() % 10000);
        scale(a, 1.5f, n);
        scale_serial(b, 1.5f, n);
        CHECK_SAME(memcmp(a, b, sizeof a), 0, n);
    }
    puts("ok");
}
