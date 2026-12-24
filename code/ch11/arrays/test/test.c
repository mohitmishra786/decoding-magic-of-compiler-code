#include "check.h"
struct particle { float x, y, z, vx, vy, vz, mass; int id; };
struct particles { float *x, *y, *z, *vx, *vy, *vz, *mass; int *id; };
void move_structs(struct particle *, float, int), move_arrays(const struct particles *, float, int);
void move_from_c(float *, const float *, float, size_t);

int main(void)
{
    static struct particle a[100];
    static float x[100], rx[100], vx[100];
    struct particles b = {.x = x, .vx = vx};
    for (int n = 0; n <= 100; n++) {
        for (int i = 0; i < 100; i++) {
            a[i].x = x[i] = rx[i] = (float)(random_u32() % 100);
            a[i].vx = vx[i] = (float)(random_u32() % 100);
            a[i].y = 7;
        }
        move_structs(a, 2, n);
        move_arrays(&b, 2, n);
        move_from_c(rx, vx, 2, (size_t)n);
        for (int i = 0; i < 100; i++) {
            CHECK_SAME(a[i].x, x[i], n);
            CHECK_SAME(rx[i], x[i], n);
            CHECK_SAME(a[i].y, 7, n);
        }
    }
    puts("ok");
}
