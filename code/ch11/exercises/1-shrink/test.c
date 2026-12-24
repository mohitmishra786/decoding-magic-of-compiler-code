#include "check.h"
#include <stdbool.h>
size_t record_size(void);
bool keeps(uint64_t, uint32_t, uint16_t, uint8_t, bool, double);

int main(void)
{
    CHECK_SAME(keeps(~0ull, ~0u, 0xFFFF, 0xFF, true, 0.1), 1, 0);
    CHECK_SAME(record_size(), 24, 0);
    return 0;
}
