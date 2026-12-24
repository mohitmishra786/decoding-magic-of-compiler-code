/* Every length from 0 to 70, so that body and tail both run, then ranges that
 * overlap at every small distance. The overlap must give the scalar result. */
#include "check.h"
typedef void add(float *, const float *, const float *, int);
add add_arrays, ref_add_arrays, add_apart, add_transform;
void add_1024(float *, const float *, const float *);

enum { ROOM = 1100 };
static float a[ROOM], b[ROOM], c[ROOM], want[ROOM];

static void fill(void)
{
    for (int i = 0; i < ROOM; i++) {
        a[i] = (float)(random_u32() % 1000);
        b[i] = (float)(random_u32() % 1000);
        c[i] = want[i] = -1;
    }
}

int main(void)
{
    add *all[] = {add_arrays, add_apart, add_transform};
    for (int k = 0; k < 3; k++)
        for (int n = 0; n <= 70; n++) {
            fill();
            ref_add_arrays(want, a, b, n);
            all[k](c, a, b, n);
            CHECK_SAME(memcmp(c, want, sizeof c), 0, n);
        }
    fill();
    ref_add_arrays(want, a, b, 1024);
    add_1024(c, a, b);
    CHECK_SAME(memcmp(c, want, sizeof c), 0, 1024);
    for (int distance = 0; distance < 40; distance++) {
        fill();
        memcpy(want, a, sizeof a);
        ref_add_arrays(want + distance, want, b, 500);
        add_arrays(a + distance, a, b, 500);
        CHECK_SAME(memcmp(a, want, sizeof a), 0, distance);
    }
    puts("ok");
}
