#include <stddef.h>
void *memset(void *, int, size_t);
void *memcpy(void *restrict, const void *restrict, size_t);

int main(void)
{
    static unsigned char a[300], b[300];
    void *(*volatile fill)(void *, int, size_t) = memset;
    void *(*volatile copy)(void *restrict, const void *restrict, size_t) = memcpy;
    for (size_t n = 0; n < 299; n++) {
        for (size_t i = 0; i < 300; i++)
            a[i] = (unsigned char)(i + n), b[i] = 1;
        if (copy(b, a, n) != b || b[n] != 1)
            return 1;
        for (size_t i = 0; i < n; i++)
            if (b[i] != a[i])
                return 2;
        unsigned char next = a[n];
        if (fill(a, 0x1A5, n) != a || a[n] != next)
            return 3;
        for (size_t i = 0; i < n; i++)
            if (a[i] != 0xA5)
                return 4;
    }
    return 0;
}
