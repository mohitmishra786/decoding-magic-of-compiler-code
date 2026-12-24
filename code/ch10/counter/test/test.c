#include "check.h"
void sum_into_int(int *, const int *, int), sum_into_float(float *, const int *, int);
int same_type(int *, int *), other_type(int *, float *), bytes(int *, unsigned char *);

int main(void)
{
    int a[100], positive = 0;
    for (int n = 0; n < 100; n++) {
        int i = 5;
        float f = 5;
        sum_into_int(&i, a, n);
        sum_into_float(&f, a, n);
        CHECK_SAME(i, 5 + positive, n);
        CHECK_SAME(f, 5 + positive, n);
        a[n] = (int)random_u32();
        positive += a[n] > 0;
    }
    int x = 0, y = 0;
    float f;
    unsigned char c;
    CHECK_SAME(same_type(&x, &y), 1, 0);
    CHECK_SAME(same_type(&x, &x), 2, 0);
    CHECK_SAME(other_type(&x, &f), 1, 0);
    CHECK_SAME(bytes(&x, &c), 1, 0);
    puts("ok");
}
