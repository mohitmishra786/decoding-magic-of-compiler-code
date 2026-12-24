#include "check.h"
int sum_to(int);

int main(void)
{
    int want = 0;
    for (int n = -5; n <= 65535; n++) {
        want += n > 0 ? n : 0;
        CHECK_SAME(sum_to(n), want, n);
    }
    return 0;
}
