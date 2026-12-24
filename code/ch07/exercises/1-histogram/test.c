#include "check.h"
#include <omp.h>
void histogram(const unsigned char *, int, long[4]);

int main(void)
{
    enum { N = 4000000 };
    static unsigned char a[N];
    long want[4] = {0}, got[4];
    for (int i = 0; i < N; i++)
        want[a[i] = random_u32() % 4]++;
    omp_set_num_threads(4);
    for (int run = 0; run < 10; run++) {
        histogram(a, N, got);
        for (int k = 0; k < 4; k++)
            CHECK_SAME(got[k], want[k], k);
    }
    return 0;
}
