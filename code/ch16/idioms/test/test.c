#include "check.h"
void clear(int *, size_t), minus_ones(int *, size_t), ones(int *, size_t), clear_rs_c(int *, size_t);
void copy(int *restrict, const int *restrict, size_t), move_down(int *, size_t);
size_t length(const char *);
enum { MOST = 200 };
static int a[MOST + 2], b[MOST + 2];

static void fill(void)
{
    for (int i = 0; i < MOST + 2; i++)
        a[i] = b[i] = (int)random_u32();
}

/* The first n elements have the value, and the one behind them is untouched. */
static void all(int value, size_t n)
{
    for (size_t i = 0; i < n; i++)
        CHECK_SAME(a[i], value, n);
    CHECK_SAME(a[n], b[n], n);
}

int main(void)
{
    static char text[MOST + 1];
    for (size_t n = 0; n <= MOST; n++) {
        fill(), clear(a, n), all(0, n);
        fill(), clear_rs_c(a, n), all(0, n);
        fill(), minus_ones(a, n), all(-1, n);
        fill(), ones(a, n), all(1, n);
        fill(), move_down(a, n);
        for (size_t i = 0; i < n; i++)
            CHECK_SAME(a[i], i + 1 < n ? b[i + 1] : b[i], n);
        fill(), clear(a, MOST), copy(a, b, n);
        for (size_t i = 0; i < MOST; i++)
            CHECK_SAME(a[i], i < n ? b[i] : 0, n);
        CHECK_SAME(length(text), n < MOST ? n : MOST, n);
        if (n < MOST)
            text[n] = 'x';
    }
    puts("ok");
}
