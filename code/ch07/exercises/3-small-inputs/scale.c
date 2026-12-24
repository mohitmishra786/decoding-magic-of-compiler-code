/* Exercise 3: for short arrays, waking the threads costs more than the loop.
 * Measure where the parallel version starts to win on your machine, with
 * code/ch07/measure/threads.c. Then change this function so that it uses one
 * thread below that size. The function returns the number of threads it used.
 * The test wants one thread for 100 elements and several for 20 million. */
#include <omp.h>

int scale(float *a, float factor, int n)
{
    int threads = 1;
#pragma omp parallel
    {
#pragma omp single
        threads = omp_get_num_threads();
#pragma omp for
        for (int i = 0; i < n; i++)
            a[i] *= factor;
    }
    return threads;
}
