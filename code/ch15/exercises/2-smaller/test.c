#include <stdio.h>
#include <string.h>
void stamp(char *, const unsigned[6]);

int main(void)
{
    static const struct { unsigned t[6]; const char *text; } all[] = {
        {{2026, 12, 24, 8, 5, 9}, "2026-12-24 08:05:09"},
        {{2000, 1, 1, 0, 0, 0}, "2000-01-01 00:00:00"},
        {{33, 10, 31, 23, 59, 59}, "0033-10-31 23:59:59"},
        {{12345, 6, 7, 10, 20, 30}, "12345-06-07 10:20:30"},
    };
    for (size_t i = 0; i < sizeof all / sizeof *all; i++) {
        char to[80];
        stamp(to, all[i].t);
        if (strcmp(to, all[i].text)) {
            printf("case %zu: got \"%s\"\n", i, to);
            return 1;
        }
    }
    return 0;
}
