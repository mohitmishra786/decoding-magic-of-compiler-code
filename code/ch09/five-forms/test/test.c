/* The objects are opaque to C. */
#include "check.h"
int through_base(const void *), through_open(const void *), through_final(const void *);
int through_name(const void *), through_object(int, int);
void *new_rect(int, int), *new_square(int);
void drop(void *);

int main(void)
{
    for (int w = 0; w < 40; w++) {
        void *s = new_square(w);
        CHECK_SAME(through_final(s), w * w, w);
        CHECK_SAME(through_base(s), w * w, w);
        drop(s);
        for (int h = 0; h < 40; h++) {
            void *r = new_rect(w, h);
            CHECK_SAME(through_base(r), w * h, w);
            CHECK_SAME(through_open(r), w * h, w);
            CHECK_SAME(through_name(r), w * h, w);
            CHECK_SAME(through_object(w, h), w * h, w);
            drop(r);
        }
    }
    puts("ok");
}
