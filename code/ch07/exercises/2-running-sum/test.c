#include "check.h"
#include <omp.h>
void running_sum(unsigned *, int);

int main(void)
{
    enum { N = 1000000 };
    static unsigned a[N], want[N];
    static const int sizes[] = {0, 1, 2, 3, 4, 5, 17, 1000, N};
    omp_set_num_threads(4);
    for (int k = 0; k < 9; k++) {
        unsigned sum = 0;
        for (int i = 0; i < sizes[k]; i++) {
            a[i] = random_u32();
            want[i] = sum += a[i];
        }
        running_sum(a, sizes[k]);
        for (int i = 0; i < sizes[k]; i++)
            CHECK_SAME(a[i], want[i], i);
    }
    return 0;
}
