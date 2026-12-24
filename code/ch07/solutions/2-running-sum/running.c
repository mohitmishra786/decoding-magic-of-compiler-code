/* First pass: each thread sums its own block and publishes the total. Then one
 * thread turns the totals into the sum of all blocks before each block. Second
 * pass: each thread computes the running sum of its block, starting from
 * that number. Additions of unsigned numbers may be regrouped, so the result is
 * the same.
 *
 * Common wrong answer: one pass that adds the last element of the previous
 * block. That element is not final when the next thread reads it. */
#include <omp.h>

enum { MOST = 256 };

void running_sum(unsigned *a, int n)
{
    unsigned before[MOST + 1] = {0};
#pragma omp parallel num_threads(omp_get_max_threads() < MOST ? omp_get_max_threads() : MOST)
    {
        int threads = omp_get_num_threads(), me = omp_get_thread_num();
        int first = (int)((long long)n * me / threads);
        int last = (int)((long long)n * (me + 1) / threads);
        unsigned sum = 0;
        for (int i = first; i < last; i++)
            sum += a[i];
        before[me + 1] = sum;
#pragma omp barrier
#pragma omp single
        for (int t = 1; t <= threads; t++)
            before[t] += before[t - 1];
        sum = before[me];
        for (int i = first; i < last; i++)
            a[i] = sum += a[i];
    }
}
