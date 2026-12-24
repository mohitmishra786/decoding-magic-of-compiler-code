#include "check.h"
#include "fast.h"
const char *input(void);

int main(void)
{
    char text[11];
    for (int i = 0; i < 1000000; i++) {
        uint32_t x = check_input(i);
        snprintf(text, sizeof text, "%u", (unsigned)x);
        CHECK_SAME(fast(text), x, x);
    }
    const char *p = input();
    size_t size = strlen(p);
    CHECK_SAME(size >= 1 && size <= 18 && strspn(p, "0123456789") == size, 1, size);
    if (fast(p) == strtoull(p, NULL, 10)) {
        printf("fast() reads %s correctly\n", p);
        return 1;
    }
    return 0;
}
