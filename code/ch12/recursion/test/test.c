#include "check.h"
unsigned factorial(unsigned), factorial_tail(unsigned, unsigned);
unsigned fibonacci(unsigned), fibonacci_loop(unsigned), fibonacci_rs(unsigned);

int main(void)
{
    unsigned product = 1;
    for (unsigned n = 0; n < 40; product *= ++n) {
        CHECK_SAME(factorial(n), product, n);
        CHECK_SAME(factorial_tail(n, 1), product, n);
    }
    unsigned a = 0, b = 1;
    for (unsigned n = 0; n < 25; n++) {
        CHECK_SAME(fibonacci(n), a, n);
        CHECK_SAME(fibonacci_rs(n), a, n);
        CHECK_SAME(fibonacci_loop(n), a, n);
        unsigned c = a + b;
        a = b, b = c;
    }
    puts("ok");
}
