/* This program computes invoices. It must print the same digits as at -O0 on every
 * machine, and its integer loop must use vector instructions. */
#include <stdio.h>

double weighted(const double *a, const double *b, int n)
{
    double sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i] * b[i];
    return sum;
}

int count(const int *a, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i];
    return sum;
}

int main(void)
{
    static double a[1000], b[1000];
    static int c[1000];
    for (int i = 0; i < 1000; i++) {
        a[i] = 0.1 * (i % 37) + 1e6 * (i % 3);
        b[i] = 1.0 / (i + 3);
        c[i] = i;
    }
    printf("%a %d\n", weighted(a, b, 1000), count(c, 1000));
}
