#include "check.h"
int twice(int), twice_pure(int), sum_any(const int *, size_t), sum_of_eights(const int *, size_t);
int checked_total(const int *, int), checked_total_cold(const int *, int);
static int reports;
int look_up(int key) { return key * 3; }
int look_up_pure(int key) { return key * 3; }
void report(int code) { reports += code; }
void report_cold(int code) { reports += code; }

int main(void)
{
    static int a[256];
    for (int i = 0; i < 256; i++)
        a[i] = (int)(random_u32() % 1000);
    a[5] = -4;
    int sum = 0;
    for (int n = 0; n < 256; n++) {
        CHECK_SAME(twice(n), 6 * n, n);
        CHECK_SAME(twice_pure(n), 6 * n, n);
        CHECK_SAME(sum_any(a, (size_t)n), sum, n);
        if (n && n % 8 == 0)
            CHECK_SAME(sum_of_eights(a, (size_t)n), sum, n);
        reports = 0;
        CHECK_SAME(checked_total(a, n), sum, n);
        CHECK_SAME(checked_total_cold(a, n), sum, n);
        CHECK_SAME(reports, n > 5 ? 10 : 0, n);
        sum += a[n];
    }
    puts("ok");
}
