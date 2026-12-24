#include <stddef.h>

// ANCHOR: pure
int look_up(int key);
__attribute__((pure)) int look_up_pure(int key);

int twice(int key)
{
    return look_up(key) + look_up(key);
}

int twice_pure(int key)
{
    return look_up_pure(key) + look_up_pure(key);
}
// ANCHOR_END: pure

// ANCHOR: known
#define KNOWN(fact) \
    do { if (!(fact)) __builtin_unreachable(); } while (0)

int sum_any(const int *a, size_t n)
{
    int sum = 0;
    for (size_t i = 0; i < n; i++)
        sum += a[i];
    return sum;
}

int sum_of_eights(const int *a, size_t n)
{
    KNOWN(n > 0 && n % 8 == 0);
    int sum = 0;
    for (size_t i = 0; i < n; i++)
        sum += a[i];
    return sum;
}
// ANCHOR_END: known

// ANCHOR: cold
void report(int code);
__attribute__((cold)) void report_cold(int code);

int checked_total(const int *a, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++) {
        if (a[i] < 0)
            report(i);
        sum += a[i];
    }
    return sum;
}

int checked_total_cold(const int *a, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++) {
        if (a[i] < 0)
            report_cold(i);
        sum += a[i];
    }
    return sum;
}
// ANCHOR_END: cold
