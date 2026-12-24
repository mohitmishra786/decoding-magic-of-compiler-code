#include "check.h"
#include <omp.h>
int scale(float *, float, int);

int main(void)
{
    enum { N = 20000000 };
    float *a = malloc(N * sizeof *a);
    for (int i = 0; i < N; i++)
        a[i] = 1;
    omp_set_num_threads(4);
    CHECK_SAME(scale(a, 2, 100), 1, 100);
    CHECK_SAME(scale(a, 2, N) > 1, 1, N);
    for (int i = 0; i < N; i++)
        CHECK_SAME(a[i], i < 100 ? 4 : 2, i);
    free(a);
    return 0;
}
