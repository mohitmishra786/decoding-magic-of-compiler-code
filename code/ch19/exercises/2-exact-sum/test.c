#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
float sum(const float *, size_t);

int main(void)
{
    enum { N = 10000000 };
    float *a = malloc(N * sizeof *a);
    if (!a)
        return 1;
    for (int i = 0; i < N; i++)
        a[i] = 0.1f;
    double s = sum(a, N);
    a[0] = 16777216;
    for (int i = 1; i <= 1000; i++)
        a[i] = 1;
    double t = sum(a, 1001);
    free(a);
    if (s < 999999.9 || s > 1000000.2 || t != 16778216) {
        printf("%f and %f\n", s, t);
        return 1;
    }
    return 0;
}
