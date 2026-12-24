#include "check.h"
struct shape_calls;
struct shape { const struct shape_calls *calls; int w, h; };
extern const struct shape_calls rect_calls;
int shape_area(const struct shape *), area_rs(int, int);

int main(void)
{
    for (int w = 1; w < 40; w++)
        for (int h = 1; h < 40; h++) {
            struct shape s = {&rect_calls, w, h};
            CHECK_SAME(shape_area(&s), w * h, w);
            CHECK_SAME(area_rs(w, h), w * h, w);
        }
    puts("ok");
}
