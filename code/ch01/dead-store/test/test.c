#include "check.h"
void set_twice(int *), set_around_call(int *);
static int value, seen;
void report(void) { seen = value; }

int main(void)
{
    set_twice(&value);
    CHECK_SAME(value, 2, 0);
    set_around_call(&value);
    CHECK_SAME(seen, 1, 0);
    CHECK_SAME(value, 2, 0);
    puts("ok");
}
