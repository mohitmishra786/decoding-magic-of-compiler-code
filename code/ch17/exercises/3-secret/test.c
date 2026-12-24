#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
void choose(uint32_t *, const uint32_t *, const uint32_t *, size_t, uint32_t);

/* With an argument the secret stays unset, and Valgrind reports what depends on it. */
int main(int argc, char **argv)
{
    static uint32_t a[40], b[40], to[40];
    uint32_t *volatile secret = malloc(sizeof *secret);
    (void)argv;
    if (!secret)
        return 1;
    for (uint32_t i = 0; i < 40; i++)
        a[i] = i, b[i] = 1000 + i;
    if (argc > 1) {
        for (size_t n = 0; n <= 40; n++)
            choose(to, a, b, n, *secret);
        return 0;
    }
    for (*secret = 0; *secret < 4; ++*secret)
        for (size_t n = 0; n <= 40; n++) {
            choose(to, a, b, n, *secret);
            for (size_t i = 0; i < n; i++)
                if (to[i] != (*secret & 1 ? b[i] : a[i]))
                    return 2;
        }
    return 0;
}
