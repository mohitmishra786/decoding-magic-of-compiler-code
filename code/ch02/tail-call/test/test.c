#include "check.h"
int step(int x) { return x * 2; }
int call_last(int), call_then_add(int), call_last_rs(int);

int main(void)
{
    CHECK_SAME(call_last(4), 10, 4);
    CHECK_SAME(call_then_add(4), 11, 4);
    CHECK_SAME(call_last_rs(4), 10, 4);
    puts("ok");
}
