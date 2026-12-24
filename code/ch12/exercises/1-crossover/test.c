#include "check.h"
int crossover(void);

int main(void)
{
    int n = crossover();
    CHECK_SAME(n > 0 && (n & (n - 1)) == 0, 1, n);
    CHECK_SAME(n >= 4 && n <= 512, 1, n);
    return 0;
}
