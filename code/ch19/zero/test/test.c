#include "check.h"
#include <math.h>
double tidy(double), infinite(void);

int main(void)
{
    CHECK_SAME(signbit(tidy(-0.0)) != 0, 0, 0);
    CHECK_SAME(tidy(-5), -5, 0);
    CHECK_SAME(isinf(infinite()) != 0, 1, 0);
    puts("ok");
}
