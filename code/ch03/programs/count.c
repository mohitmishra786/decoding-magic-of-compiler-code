/* Evaluate one of the polynomials many times, for an instruction count. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

double horner(double x, const double *c), estrin(double x, const double *c);

int main(int argc, char **argv)
{
    static const double c[8] = {0.5, 0.25, 0.125, 0.0625, 0.03, 0.02, 0.01, 0.005};
    if (argc < 3)
        return 1;
    double (*f)(double, const double *) = strcmp(argv[1], "horner") ? estrin : horner;
    double x = 0.1;
    for (long i = atol(argv[2]); i > 0; i--)
        x = f(x, c);
    printf("%.6f\n", x);
}
