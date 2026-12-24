#include "check.h"
long total_sscanf(const char *);
long total_strtol(const char *, const char *), total_digits(const char *, const char *);
long total_memchr(const char *, const char *);
int64_t total_rust(const char *, size_t);

/* A number with one to `most` digits. */
static long some(int most)
{
    long limit = 1;
    for (int n = 1 + (int)(random_u32() % (unsigned)most); n > 0; n--)
        limit *= 10;
    return (long)(((uint64_t)random_u32() << 32 | random_u32()) % (uint64_t)limit);
}

int main(void)
{
    for (int round = 0; round < 3000; round++) {
        char text[4000];
        int size = 0, lines = (int)(random_u32() % 40), most = round % 2 ? 6 : 12;
        long want = 0;
        for (int i = 0; i < lines; i++) {
            long cents = some(most);
            want += cents;
            size += snprintf(text + size, sizeof text - (size_t)size, "%ld,%ld,%ld,%ld\n", some(10), some(9), cents, some(3));
        }
        char *exact = malloc((size_t)size + 1); /* a sanitizer sees every byte too far */
        if (!exact)
            return 1;
        memcpy(exact, text, (size_t)size + 1);
        CHECK_SAME(total_sscanf(exact), want, round);
        CHECK_SAME(total_strtol(exact, exact + size), want, round);
        char *tight = malloc((size_t)size ? (size_t)size : 1);
        if (!tight)
            return 1;
        memcpy(tight, text, (size_t)size);
        CHECK_SAME(total_digits(tight, tight + size), want, round);
        CHECK_SAME(total_memchr(tight, tight + size), want, round);
        CHECK_SAME(total_rust(tight, (size_t)size), want, round);
        free(exact);
        free(tight);
    }
    puts("ok");
}
