#include "check.h"
void copy_16(char *, const char *), copy_n(char *, const char *, size_t);
void copy_usually_16(char *, const char *, size_t);

int main(void)
{
    char from[64], to[64], want[64];
    for (size_t n = 0; n <= 64; n++) {
        for (int i = 0; i < 64; i++)
            from[i] = (char)random_u32(), to[i] = want[i] = 7;
        memcpy(want, from, n);
        copy_n(to, from, n);
        CHECK_SAME(memcmp(to, want, 64), 0, n);
        memset(to, 7, 64);
        copy_usually_16(to, from, n);
        CHECK_SAME(memcmp(to, want, 64), 0, n);
        if (n == 16) {
            memset(to, 7, 64);
            copy_16(to, from);
            CHECK_SAME(memcmp(to, want, 64), 0, n);
        }
    }
    puts("ok");
}
