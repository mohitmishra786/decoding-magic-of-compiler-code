#include "check.h"
unsigned sum_of_squares(unsigned), multiples(unsigned, unsigned), multiples_divide(unsigned, unsigned);

int main(void)
{
    unsigned sum = 0;
    for (unsigned n = 0; n < 3000; n++) {
        CHECK_SAME(sum_of_squares(n), sum, n);
        sum += n * n;
        unsigned d = 1 + random_u32() % 40, count = 0;
        for (unsigned i = 0; i < n; i += d)
            count++;
        CHECK_SAME(multiples(n, d), count, n);
        CHECK_SAME(multiples_divide(n, d), count, n);
    }
    puts("ok");
}
