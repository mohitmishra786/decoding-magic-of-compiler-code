#include "check.h"
#include <math.h>
int is_missing(double);
double mean_present(const double *, size_t);

int main(void)
{
    double a[] = {1, NAN, 3, NAN, 5};
    CHECK_SAME(is_missing(NAN), 1, 0);
    CHECK_SAME(is_missing(1), 0, 0);
    CHECK_SAME(is_missing(INFINITY), 0, 0);
    CHECK_SAME(mean_present(a, 5), 3, 0);
    CHECK_SAME(mean_present(a, 0), 0, 0);
    puts("ok");
}
