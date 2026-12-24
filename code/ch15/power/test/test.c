#include "check.h"
int cube(int), ref_cube(int), cube_apart(int), cube_rs(int);

int main(void)
{
    for (int x = -1290; x <= 1290; x++) {
        CHECK_SAME(cube(x), x * x * x, x);
        CHECK_SAME(cube_apart(x), ref_cube(x), x);
        CHECK_SAME(cube_rs(x), ref_cube(x), x);
    }
    puts("ok");
}
