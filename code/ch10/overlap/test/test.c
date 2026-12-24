/* Whole numbers, separate arrays, then every overlap up to 40 elements. */
#include "check.h"
typedef void work(float *, const float *, float, int);
work saxpy, ref_saxpy, saxpy_restrict;
void saxpy_from_c(float *, const float *, float, int);
struct arrays { float *p[8]; };
void sum_of_seven(const struct arrays *, int);
void scatter(float *, const float *, const int *, int);

enum { ROOM = 400 };
static float x[ROOM], y[ROOM], want[ROOM], start[ROOM];

int main(void)
{
    work *all[] = {saxpy, saxpy_restrict, saxpy_from_c};
    for (int i = 0; i < ROOM; i++)
        x[i] = (float)(random_u32() % 100), start[i] = (float)(random_u32() % 100);
    for (int k = 0; k < 3; k++)
        for (int n = 0; n <= 100; n++) {
            memcpy(y, start, sizeof y);
            all[k](y, x, 3, n);
            for (int i = 0; i < ROOM; i++)
                CHECK_SAME(y[i], i < n ? start[i] + 3 * x[i] : start[i], n);
        }
    for (int shift = -40; shift <= 40; shift++) {
        for (int i = 0; i < ROOM; i++)
            y[i] = want[i] = (float)(i % 3);
        saxpy(y + 100 + shift, y + 100, 1, 24);
        ref_saxpy(want + 100 + shift, want + 100, 1, 24);
        CHECK_SAME(memcmp(y, want, sizeof y), 0, shift);
    }
    static float data[8][100];
    struct arrays s;
    int at[100];
    for (int k = 0; k < 8; k++) {
        s.p[k] = data[k];
        for (int i = 0; i < 100; i++)
            data[k][i] = (float)(random_u32() % 100);
    }
    sum_of_seven(&s, 100);
    memcpy(y, start, sizeof y);
    for (int i = 0; i < 100; i++) {
        float sum = 0;
        for (int k = 1; k < 8; k++)
            sum += data[k][i];
        CHECK_SAME(data[0][i], sum, i);
        at[i] = i % 10;
    }
    scatter(y, x, at, 100);
    for (int i = 0; i < 10; i++) {
        float sum = start[i];
        for (int k = i; k < 100; k += 10)
            sum += x[k];
        CHECK_SAME(y[i], sum, i);
    }
    puts("ok");
}
