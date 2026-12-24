#include "check.h"
void join(char *, const char *const *, size_t);

int main(void)
{
    static const char *const some[] = {"", "a", "loop", "unrolled", "vectorisation", "of"};
    static const char *words[300];
    static char out[5000], want[5000];
    for (int round = 0; round < 2000; round++) {
        size_t n = random_u32() % 300, size = 0;
        for (size_t i = 0; i < n; i++) {
            words[i] = some[random_u32() % 6];
            for (const char *c = words[i]; *c; c++)
                want[size++] = *c;
            want[size++] = ' ';
        }
        want[size] = 0;
        memset(out, '#', sizeof out);
        join(out, words, n);
        CHECK_SAME(strcmp(out, want), 0, round);
        CHECK_SAME(out[size + 1], '#', round);
    }
    return 0;
}
