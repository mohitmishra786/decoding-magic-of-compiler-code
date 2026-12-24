#include "check.h"
unsigned bits_memcpy(float), bits_union(float), bits_cast(float);

int main(void)
{
    CHECK_SAME(bits_memcpy(1.0f), 0x3F800000, 0);
    for (int i = 0; i < 100000; i++) {
        float x = (float)(int)random_u32();
        CHECK_SAME(bits_union(x), bits_memcpy(x), i);
        CHECK_SAME(bits_cast(x), bits_memcpy(x), i);
    }
    puts("ok");
}
