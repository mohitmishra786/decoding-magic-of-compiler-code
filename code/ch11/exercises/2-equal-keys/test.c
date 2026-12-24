#include "check.h"
#include <stdbool.h>
struct key { uint8_t kind; uint32_t number; };
bool equal(const struct key *, const struct key *);

int main(void)
{
    struct key a, b;
    memset(&a, 0x00, sizeof a);
    memset(&b, 0xFF, sizeof b);
    unsigned char kind = 3;
    uint32_t number = 1000;
    memcpy(&a.kind, &kind, 1), memcpy(&b.kind, &kind, 1);
    memcpy(&a.number, &number, 4), memcpy(&b.number, &number, 4);
    CHECK_SAME(equal(&a, &b), 1, 0);
    number++;
    memcpy(&b.number, &number, 4);
    CHECK_SAME(equal(&a, &b), 0, 1);
    return 0;
}
