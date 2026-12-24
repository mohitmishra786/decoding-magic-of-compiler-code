#include "check.h"
int mod16(int);

int main(void)
{
    for (int x = -100; x <= 100; x++)
        CHECK_SAME(mod16(x), x % 16, x);
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int x = (int)check_input(i);
        CHECK_SAME(mod16(x), x % 16, x);
    }
    return 0;
}
