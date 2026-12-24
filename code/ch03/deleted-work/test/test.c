#include "check.h"
int sum_returned(const int *, int);
void sum_unused(const int *, int), sum_kept(const int *, int);
void sum_volatile(const int *, int), sum_kept_cpp(const int *, int);
void sum_unused_rs(const int *, size_t), sum_kept_rs(const int *, size_t);

int main(void)
{
    static int a[1000];
    long long want = 0;
    for (int i = 0; i < 1000; i++) {
        a[i] = (int)check_input(i) / 2048;
        want += a[i];
    }
    CHECK_SAME(sum_returned(a, 1000), want, 0);
    /* The others return nothing. They must only run without an error. */
    sum_unused(a, 1000);
    sum_kept(a, 1000);
    sum_volatile(a, 1000);
    sum_kept_cpp(a, 1000);
    sum_unused_rs(a, 1000);
    sum_kept_rs(a, 1000);
    puts("ok");
}
