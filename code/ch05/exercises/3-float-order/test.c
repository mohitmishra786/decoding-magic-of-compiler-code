#include "check.h"
float squares(const float *, int);

int main(void)
{
    static float a[300];
    for (int n = 0; n <= 300; n++) {
        int want = 0;
        for (int i = 0; i < n; i++) {
            int x = (int)(random_u32() % 201) - 100;
            a[i] = (float)x;
            want += x * x;
        }
        CHECK_SAME(squares(a, n), want, n);
    }
    return 0;
}
