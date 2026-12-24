#include "check.h"
int step(int, int), ref_step(int, int), step_trusting(int, int);

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        int x = (int)(random_u32() % 200001) - 100000, op = (int)(random_u32() % 9) - 1;
        if (x < 0 && op == 5)
            continue; /* a shift of a negative number has no meaning in C17 */
        CHECK_SAME(step(op, x), ref_step(op, x), op);
        if (op >= 0 && op < 6)
            CHECK_SAME(step_trusting(op, x), ref_step(op, x), op);
    }
    puts("ok");
}
