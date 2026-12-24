#include "check.h"
float div_by_4(float), ref_div_by_4(float), div_by_3(float), ref_div_by_3(float);

static uint32_t bits(float f)
{
    uint32_t u;
    memcpy(&u, &f, sizeof u);
    return u;
}

int main(void)
{
    int differ = 0;
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t u = check_input(i);
        float x;
        memcpy(&x, &u, sizeof x);
        if (x != x)
            continue; /* a NaN has more than one valid bit pattern */
        CHECK_SAME(bits(div_by_4(x)), bits(ref_div_by_4(x)), u);
        CHECK_SAME(bits(div_by_3(x)), bits(ref_div_by_3(x)), u);
        volatile float third = 1.0f / 3.0f;
        differ += bits(x * third) != bits(div_by_3(x));
    }
    /* The reason the compiler may not multiply by 1/3: */
    if (differ == 0)
        return 1;
    puts("ok");
}
