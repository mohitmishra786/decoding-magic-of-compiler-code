#include "check.h"
#include "cachesim.h"
void touch(const void *address) { cache_touch((uint64_t)(uintptr_t)address); }
void add(uint32_t, const char *);
int find(uint32_t);
const char *name_of(int);

int main(void)
{
    char name[20];
    for (uint32_t i = 0; i < 1000; i++) {
        snprintf(name, sizeof name, "user %u", i);
        add(i * 7, name);
    }
    cache_reset();
    CHECK_SAME(find(1), -1, 1);
    if (cache_misses > 100 || cache_misses < 1) {
        printf("%ld misses\n", cache_misses);
        return 1;
    }
    CHECK_SAME(find(7 * 123), 123, 123);
    CHECK_SAME(strcmp(name_of(123), "user 123"), 0, 123);
    return 0;
}
