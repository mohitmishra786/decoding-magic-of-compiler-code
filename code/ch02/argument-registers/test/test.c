#include "check.h"
long third(long, long, long);
long eighth(long, long, long, long, long, long, long, long);
double mixed(long, double, long, double);

int main(void)
{
    CHECK_SAME(third(1, 2, 3), 3, 0);
    CHECK_SAME(eighth(1, 2, 3, 4, 5, 6, 7, 8), 8, 0);
    CHECK_SAME(mixed(1, 2, 3, 4), 4, 0);
    puts("ok");
}
