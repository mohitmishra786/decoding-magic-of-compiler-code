#include "check.h"
void merge(int *, const int *, int, const int *, int);

int main(void)
{
    static int a[60], b[60], out[121];
    for (int round = 0; round < 2000; round++) {
        int na = (int)(random_u32() % 60), nb = (int)(random_u32() % 60);
        long long sum = 0, got = 0;
        for (int i = 0; i < na; i++)
            sum += a[i] = (i ? a[i - 1] : 0) + (int)(random_u32() % 9);
        for (int i = 0; i < nb; i++)
            sum += b[i] = (i ? b[i - 1] : 0) + (int)(random_u32() % 9);
        out[na + nb] = -1;
        merge(out, a, na, b, nb);
        for (int i = 0; i < na + nb; i++) {
            got += out[i];
            CHECK_SAME(i == 0 || out[i - 1] <= out[i], 1, i);
        }
        CHECK_SAME(got, sum, round);
        CHECK_SAME(out[na + nb], -1, round);
    }
    return 0;
}
