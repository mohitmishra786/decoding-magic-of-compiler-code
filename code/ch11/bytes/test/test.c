#include "check.h"
uint32_t read_little(const unsigned char *), read_big(const unsigned char *);
uint32_t read_little_rs(const unsigned char *);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i);
        unsigned char p[5] = {0, (unsigned char)x, (unsigned char)(x >> 8), (unsigned char)(x >> 16), (unsigned char)(x >> 24)};
        CHECK_SAME(read_little(p + 1), x, x);
        CHECK_SAME(read_little_rs(p + 1), x, x);
        unsigned char q[5] = {0, p[4], p[3], p[2], p[1]};
        CHECK_SAME(read_big(q + 1), x, x);
    }
    puts("ok");
}
