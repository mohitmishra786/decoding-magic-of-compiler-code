#include "check.h"
void set_code(int, int);
int contains(int);
_Bool contains_rs(int);

int main(void)
{
    for (int i = 0; i < 4; i++)
        set_code(i, 10 * i + 10);
    for (int i = 0; i < 4; i++) {
        CHECK_SAME(contains(10 * i + 10), 1, i);
        CHECK_SAME(contains_rs(10 * i + 10), 1, i);
    }
    puts("ok"); /* a code that is not there would read behind the array */
}
