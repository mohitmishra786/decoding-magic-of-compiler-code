#include "check.h"
int read_field(unsigned char *, const unsigned char *, int, int, int);

int main(void)
{
    unsigned char packet[64], to[64];
    for (int i = 0; i < 64; i++)
        packet[i] = (unsigned char)(i * 7);
    for (int size = 0; size <= 64; size++)
        for (int offset = -2; offset <= 66; offset++)
            for (int length = -2; length <= 66; length++) {
                int inside = offset >= 0 && length >= 0 && offset <= size && length <= size - offset;
                CHECK_SAME(read_field(to, packet, size, offset, length), inside ? length : -1, offset);
                if (inside && memcmp(to, packet + offset, (size_t)length) != 0)
                    return 1;
            }
    static const int large[] = {INT_MAX, INT_MAX - 1, INT_MAX - 63, INT_MIN, 1 << 30};
    for (int i = 0; i < 5; i++)
        for (int k = 0; k <= 64; k++) {
            CHECK_SAME(read_field(to, packet, 64, k, large[i]), -1, large[i]);
            CHECK_SAME(read_field(to, packet, 64, large[i], k), -1, large[i]);
        }
    CHECK_SAME(read_field(to, packet, 64, INT_MAX, INT_MAX), -1, INT_MAX);
    return 0;
}
