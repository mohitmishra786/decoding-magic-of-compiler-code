/* What does an option break? Each column is one promise of the language. */
#include <errno.h>
#include <fenv.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
float sum_simple(const float *, size_t), sum_kahan(const float *, size_t);
int is_missing(double);
double tidy(double), infinite(void), third(double), root(double);

static double make(uint64_t bits)
{
    double x;
    memcpy(&x, &bits, sizeof x);
    return x;
}
static uint64_t bits(double x)
{
    uint64_t b;
    memcpy(&b, &x, sizeof b);
    return b;
}

int main(int argc, char **argv)
{
    static float a[1 << 20];
    for (int i = 0; i < 1 << 20; i++)
        a[i] = 0.1f;
    const char *kahan = sum_kahan(a, 1 << 20) > 104857.5f && sum_kahan(a, 1 << 20) < 104857.7f ? "ok" : "WRONG";
    float want = 0;
    for (int i = 0; i < 1 << 20; i++)
        want += a[i];
    const char *order = sum_simple(a, 1 << 20) == want ? "ok" : "other";
    const char *nan = is_missing(make(0x7FF8000000000000)) ? "ok" : "WRONG";
    const char *zero = bits(tidy(make(0x8000000000000000))) == 0 ? "ok" : "WRONG";
    int differ = 0;
    for (int x = 1; x <= 1000; x++) {
        volatile double y = x, z = 3;
        differ += third(y) != y / z;
    }
    feclearexcept(FE_ALL_EXCEPT);
    volatile double sink = infinite();
    const char *flag = fetestexcept(FE_DIVBYZERO) ? "ok" : "none";
    errno = 0;
    sink = root(-1);
    (void)sink;
    const char *error = errno == EDOM ? "ok" : "none";
    printf("%-27s %-5s %-5s %-5s %-5s %-4d %-4s %s\n", argc > 1 ? argv[1] : "", order, kahan, nan, zero, differ,
           flag, error);
}
