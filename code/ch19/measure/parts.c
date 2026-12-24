/* Time four loops, built with one part of -ffast-math at a time. */
#include "../../common/bench.h"
float sum_simple(const float *, size_t), sum_kahan(const float *, size_t), largest(const float *, size_t);
void scale(double *, size_t, double);

enum { N = 4096 };
static float a[N];
static double b[N];
static volatile float sink;

static void simple(void *u) { (void)u; sink = sum_simple(a, N); }
static void kahan(void *u) { (void)u; sink = sum_kahan(a, N); }
static void maximum(void *u) { (void)u; sink = largest(a, N); }
static void divide(void *u) { (void)u; scale(b, N, 1.0000001); }

int main(int argc, char **argv)
{
    uint32_t state = 1;
    for (int i = 0; i < N; i++) {
        state ^= state << 13, state ^= state >> 17, state ^= state << 5;
        a[i] = (float)(state >> 8) / 1000;
        b[i] = 1e100 + state;
    }
    if (argc < 2)
        return 1;
    printf("%s\n", argv[1]);
    bench_header();
    bench("sum", simple, 0, N);
    bench("Kahan", kahan, 0, N);
    bench("largest", maximum, 0, N);
    bench("divide", divide, 0, N);
}
