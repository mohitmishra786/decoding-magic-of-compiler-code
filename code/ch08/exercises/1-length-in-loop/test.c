#include "check.h"
static int calls;
size_t length(const char *s) { calls++; return strlen(s); }
void upper(char *);

int main(void)
{
    char s[] = "Predict, check, name the block.", want[] = "PREDICT, CHECK, NAME THE BLOCK.";
    upper(s);
    CHECK_SAME(strcmp(s, want), 0, 0);
    if (calls > 1) {
        printf("length() was called %d times\n", calls);
        return 1;
    }
    s[0] = 0;
    upper(s);
    CHECK_SAME(s[0], 0, 0);
    return 0;
}
