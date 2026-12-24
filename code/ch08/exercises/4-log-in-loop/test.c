#include "check.h"
int verbose;
static unsigned logged[100];
static int lines;
void log_value(int index, unsigned value) { logged[index] = value; lines++; }
void triple(unsigned *, int);

int main(void)
{
    unsigned a[100], before[100];
    for (int n = 0; n <= 100; n++) {
        for (int i = 0; i < 100; i++)
            a[i] = before[i] = random_u32();
        verbose = n % 2;
        lines = 0;
        triple(a, n);
        CHECK_SAME(lines, verbose ? n : 0, n);
        for (int i = 0; i < 100; i++) {
            CHECK_SAME(a[i], i < n ? before[i] * 3 : before[i], n);
            if (verbose && i < n)
                CHECK_SAME(logged[i], before[i], n);
        }
    }
    return 0;
}
