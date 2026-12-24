/* The bytes after the row hold a pattern that must survive. The buffers are
 * exactly as long as the row for the sanitizer. */
#include "check.h"
void to_grey(uint8_t *, const uint8_t *, int);

int main(void)
{
    for (int n = 1; n <= 100; n++) {
        uint8_t *rgb = malloc(3 * (size_t)n), *grey = malloc((size_t)n);
        static uint8_t wide_rgb[400], wide[200];
        for (int i = 0; i < 3 * n; i++)
            rgb[i] = wide_rgb[i] = (uint8_t)random_u32();
        memset(wide, 0xAA, sizeof wide);
        to_grey(wide, wide_rgb, n);
        to_grey(grey, rgb, n);
        for (int i = 0; i < n; i++) {
            int want = (77 * rgb[3 * i] + 150 * rgb[3 * i + 1] + 29 * rgb[3 * i + 2]) >> 8;
            CHECK_SAME(grey[i], want, n);
            CHECK_SAME(wide[i], want, n);
        }
        for (int i = n; i < 200; i++)
            CHECK_SAME(wide[i], 0xAA, n);
        free(rgb);
        free(grey);
    }
    return 0;
}
