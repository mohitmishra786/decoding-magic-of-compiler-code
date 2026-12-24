/* The racy sum and the correct one, over ten million ones. */
#include <omp.h>
#include <stdio.h>
#include <stdlib.h>

unsigned sum_racy(const unsigned *, int), sum_reduced(const unsigned *, int);

int main(void)
{
    enum { N = 10000000 };
    unsigned *a = malloc(N * sizeof *a);
    for (int i = 0; i < N; i++)
        a[i] = 1;
    omp_set_num_threads(4);
    int wrong = 0;
    for (int run = 0; run < 20; run++)
        wrong += sum_racy(a, N) != N;
    printf("racy:    %d of 20 results are wrong\n", wrong);
    printf("reduced: %u\n", sum_reduced(a, N));
}
