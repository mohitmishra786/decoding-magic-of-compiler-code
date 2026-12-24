#include "check.h"
struct digit { unsigned bit; const struct digit *next; };
unsigned value(const struct digit *);

int main(void)
{
    static struct digit digits[32];
    CHECK_SAME(value(NULL), 0, 0);
    for (int i = 0; i < 100000; i++) {
        uint32_t x = check_input(i);
        for (int k = 0; k < 32; k++)
            digits[k] = (struct digit){x >> k & 1, k < 31 ? &digits[k + 1] : NULL};
        CHECK_SAME(value(digits), x, x);
    }
    return 0;
}
