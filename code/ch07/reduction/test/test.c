/* sum_racy is not called. Its result is undefined. */
#include "check.h"
unsigned sum_reduced(const unsigned *, int), sum_atomic(const unsigned *, int);
unsigned sum_threads_rs(const unsigned *, size_t);

int main(void)
{
    static unsigned a[500];
    unsigned want = 0;
    for (int n = 0; n < 500; n++) {
        CHECK_SAME(sum_reduced(a, n), want, n);
        CHECK_SAME(sum_atomic(a, n), want, n);
        CHECK_SAME(sum_threads_rs(a, (size_t)n), want, n);
        a[n] = random_u32();
        want += a[n];
    }
    puts("ok");
}
