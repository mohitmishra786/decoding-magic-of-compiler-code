/* With separate objects all versions agree. With x == a the first version adds
 * the new value of *a to *b, and the version with a copy adds the old one. */
#include "check.h"
typedef void add(int *, int *, const int *);
add add_twice, add_twice_restrict, add_twice_local, add_twice_from_c;

int main(void)
{
    add *all[] = {add_twice, add_twice_restrict, add_twice_local, add_twice_from_c};
    for (int i = -50; i < 50; i++) {
        for (int k = 0; k < 4; k++) {
            int a = 3, b = 9, x = i;
            all[k](&a, &b, &x);
            CHECK_SAME(a, 3 + i, k);
            CHECK_SAME(b, 9 + i, k);
        }
        int a = i, b = 9;
        add_twice(&a, &b, &a);
        CHECK_SAME(a, 2 * i, i);
        CHECK_SAME(b, 9 + 2 * i, i);
        a = i, b = 9;
        add_twice_local(&a, &b, &a);
        CHECK_SAME(b, 9 + i, i);
    }
    puts("ok");
}
