/* The if clause decides at run time. When it is false, the region runs on the
 * thread that arrives. The limit comes from a measurement: the size at which
 * the serial loop takes several times as long as waking the threads.
 *
 * Common wrong answer: num_threads(1) for small n through a second copy of the
 * loop. It works, and the next change will reach only one of the copies. */
#include <omp.h>

enum { WORTH_IT = 200000 };

int scale(float *a, float factor, int n)
{
    int threads = 1;
#pragma omp parallel if (n >= WORTH_IT)
    {
#pragma omp single
        threads = omp_get_num_threads();
#pragma omp for
        for (int i = 0; i < n; i++)
            a[i] *= factor;
    }
    return threads;
}
