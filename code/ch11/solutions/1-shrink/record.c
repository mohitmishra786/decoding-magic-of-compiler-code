/* Order the members by alignment: 8, 8, 4, 2, 1, 1. They fill 24 bytes without a
 * gap. In the old order the compiler had to insert 7 bytes after active, 3 after
 * level, and 6 after port. The members need 24 bytes, so no order does better.
 *
 * Common wrong answer: the smallest members first. Then a gap appears in front of
 * the first 4-byte or 8-byte member. */
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

struct record {
    uint64_t id;
    double score;
    uint32_t owner;
    uint16_t port;
    uint8_t level;
    bool active;
};

size_t record_size(void)
{
    return sizeof(struct record);
}

bool keeps(uint64_t id, uint32_t owner, uint16_t port, uint8_t level, bool active, double score)
{
    struct record r;
    r.id = id;
    r.owner = owner;
    r.port = port;
    r.level = level;
    r.active = active;
    r.score = score;
    return r.id == id && r.owner == owner && r.port == port && r.level == level
        && r.active == active && r.score >= score && r.score <= score;
}
