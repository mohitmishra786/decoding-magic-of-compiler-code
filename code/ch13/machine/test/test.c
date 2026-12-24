#include "check.h"
#include "../c/machine.h"
#include "../c/collatz.h"

long long collatz_rs(long long);

int main(void)
{
    long total = 0;
    for (long limit = 1; limit < 400; limit++) {
        CHECK_SAME(run(collatz, limit), total, limit);
        CHECK_SAME(collatz_rs(limit), total, limit);
        for (long x = limit; x > 1; x = x & 1 ? 3 * x + 1 : x / 2)
            total++;
    }
    static const struct step too_large[] = {{SET, 1, 0, 0, 2000000000}, {TRIPLE, 1, 1, 0, 0}, {JUMP, 0, 0, 0, 1}};
    CHECK_SAME(run(too_large, 0), -1, 0);
    puts("ok");
}
