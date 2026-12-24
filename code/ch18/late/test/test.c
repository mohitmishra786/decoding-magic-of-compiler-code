#include "check.h"
struct user { int id, age; };
int age(const struct user *), age_checked(const struct user *), share(int, int);

int main(void)
{
    struct user u = {1, 42};
    CHECK_SAME(age(&u), 42, 0);
    CHECK_SAME(age_checked(&u), 42, 0);
    CHECK_SAME(age_checked(0), -1, 0);
    for (int i = 1; i < 100000; i++)
        CHECK_SAME(share(i, i % 100 + 1), i / (i % 100 + 1), i);
    puts("ok");
}
