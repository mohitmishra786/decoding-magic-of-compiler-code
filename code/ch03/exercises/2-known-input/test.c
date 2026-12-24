#include "check.h"
uint32_t run(void);

int main(void)
{
    uint32_t want = 2166136261u;
    for (const char *s = "compiler"; *s; s++)
        want = (want ^ (unsigned char)*s) * 16777619u;
    CHECK_SAME(run(), want, 0);
    return 0;
}
