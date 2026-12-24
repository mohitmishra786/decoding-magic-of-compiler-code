/* Exercise 1: struct record takes 40 bytes on x86-64 and Arm64. Bring it down
 * to 24 without packing, without bit fields, and without changing the type of
 * a member. */
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

struct record {
    bool active;
    uint64_t id;
    uint8_t level;
    uint32_t owner;
    uint16_t port;
    double score;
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
