/* Two orders of the same polynomial, timed in two ways: with independent
 * inputs, and as a chain in which each input is the last result. */
#include "../../common/bench.h"

double horner(double x, const double *c), estrin(double x, const double *c);

enum { N = 100000 };
static const double c[8] = {0.5, 0.25, 0.125, 0.0625, 0.03, 0.02, 0.01, 0.005};
static volatile double sink;
typedef double function(double, const double *);

// ANCHOR: loops
static void independent(void *arg)
{
    function *f = *(function **)arg;
    double sum = 0;
    for (int i = 0; i < N; i++)
        sum += f(i * 1e-6, c);
    sink = sum;
}

static void chained(void *arg)
{
    function *f = *(function **)arg;
    double x = 0.1;
    for (int i = 0; i < N; i++)
        x = f(x, c);
    sink = x;
}
// ANCHOR_END: loops

int main(void)
{
    static function *h = horner, *e = estrin;
    bench_header();
    bench("horner, independent", independent, &h, N);
    bench("estrin, independent", independent, &e, N);
    bench("horner, chained", chained, &h, N);
    bench("estrin, chained", chained, &e, N);
}
