#include "check.h"
int is_below(int, unsigned);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int x = (int)check_input(i);
        unsigned limit = check_input(i);
        CHECK_SAME(is_below(x, limit), (long long)x < (long long)limit, x);
    }
    CHECK_SAME(is_below(-1, 10), 1, -1);
    return 0;
}
