/* Add 0.1f ten million times. */
#include <stdio.h>
#include <stdlib.h>
float sum_simple(const float *, size_t), sum_kahan(const float *, size_t);

int main(void)
{
    enum { N = 10000000 };
    float *a = malloc(N * sizeof *a);
    double exact = 0;
    if (!a)
        return 1;
    for (int i = 0; i < N; i++)
        a[i] = 0.1f, exact += 0.1f;
    printf("exact %.0f, simple %.0f, Kahan %.0f\n", exact, sum_simple(a, N), sum_kahan(a, N));
    free(a);
}
