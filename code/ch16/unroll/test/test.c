#include "check.h"
typedef void translation(uint8_t *restrict, const uint8_t *restrict, size_t, const uint8_t *restrict);
translation translate, translate_four, translate_by;
void translate_8(uint8_t *restrict, const uint8_t *restrict, const uint8_t *restrict);
uint32_t hash(const uint8_t *, size_t), hash_groups(const uint8_t *, size_t), hash_by(const uint8_t *, size_t);

int main(void)
{
    static uint8_t in[100], out[101], table[256];
    static translation *const all[] = {translate, translate_four, translate_by};
    for (int i = 0; i < 256; i++)
        table[i] = (uint8_t)(255 - i);
    for (size_t n = 0; n < 100; n++) {
        uint32_t want = 0;
        for (size_t i = 0; i < n; i++) {
            in[i] = (uint8_t)random_u32();
            want = 31 * want + in[i];
        }
        for (int k = 0; k < 3; k++) {
            memset(out, 7, sizeof out);
            all[k](out, in, n, table);
            for (size_t i = 0; i < n; i++)
                CHECK_SAME(out[i], 255 - in[i], i);
            CHECK_SAME(out[n], 7, n);
        }
        translate_8(out, in, table);
        for (size_t i = 0; i < 8; i++)
            CHECK_SAME(out[i], 255 - in[i], i);
        CHECK_SAME(hash(in, n), want, n);
        CHECK_SAME(hash_groups(in, n), want, n);
        CHECK_SAME(hash_by(in, n), want, n);
    }
    puts("ok");
}
