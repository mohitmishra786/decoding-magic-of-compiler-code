#include "check.h"
int total_checked(const char *, const char *, long *);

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
        long want = 0, got = 0;
        for (int i = 0; i < lines; i++) {
            long cents = some(most);
            want += cents;
            size += snprintf(text + size, sizeof text - (size_t)size, "%ld,%ld,%ld,%ld\n", some(10), some(9), cents, some(3));
        }
        char *tight = malloc(size ? (size_t)size : 1); /* a sanitizer sees every byte too far */
        if (!tight)
            return 1;
        memcpy(tight, text, (size_t)size);
        CHECK_SAME(total_checked(tight, tight + size, &got), 1, round);
        CHECK_SAME(got, want, round);
        /* Damage one byte. The checked version must agree with a slow reading. */
        for (int k = 0; size && k < 20; k++) {
            int at = (int)(random_u32() % (unsigned)size), good = 1;
            char old = tight[at];
            tight[at] = "0,\n- \r:x"[random_u32() % 8];
            long sum = 0;
            for (int i = 0; i < size && good;) {
                int commas = 0, minus = 0, count = 0;
                long cents = 0;
                for (; i < size && tight[i] != '\n' && commas < 2; i++)
                    commas += tight[i] == ',';
                if (i < size && tight[i] == '-')
                    minus = 1, i++;
                for (; i < size && tight[i] >= '0' && tight[i] <= '9'; i++, count++)
                    cents = cents * 10 + (tight[i] - '0');
                good = commas == 2 && count && count <= 15 && i < size && tight[i] == ',';
                while (i < size && tight[i] != '\n')
                    i++;
                i++;
                sum += minus ? -cents : cents;
            }
            CHECK_SAME(total_checked(tight, tight + size, &got), good, at);
            if (good)
                CHECK_SAME(got, sum, at);
            tight[at] = old;
        }
        free(tight);
    }
    puts("ok");
}
