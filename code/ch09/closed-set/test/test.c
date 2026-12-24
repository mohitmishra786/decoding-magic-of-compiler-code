#include "check.h"
struct rect { int w, h; };
int total_rects(const struct rect *, int), total_squares(const int *, int);
int area_of_kind(int, int, int);

int main(void)
{
    static struct rect r[100];
    static int s[100];
    int rects = 0, squares = 0;
    for (int n = 0; n < 100; n++) {
        CHECK_SAME(total_rects(r, n), rects, n);
        CHECK_SAME(total_squares(s, n), squares, n);
        r[n].w = (int)(random_u32() % 100), r[n].h = (int)(random_u32() % 100);
        s[n] = (int)(random_u32() % 100);
        rects += r[n].w * r[n].h;
        squares += s[n] * s[n];
        CHECK_SAME(area_of_kind(0, r[n].w, r[n].h), r[n].w * r[n].h, n);
        CHECK_SAME(area_of_kind(1, s[n], 0), s[n] * s[n], n);
        CHECK_SAME(area_of_kind(2, s[n], 0), s[n], n);
    }
    puts("ok");
}
