/* Exercise 2: equal() compares two keys byte by byte. Two keys with the same
 * members sometimes count as different. Explain why, and repair it. */
#include <stdbool.h>
#include <stdint.h>
#include <string.h>

struct key {
    uint8_t kind;
    uint32_t number;
};

bool equal(const struct key *a, const struct key *b)
{
    return memcmp(a, b, sizeof *a) == 0;
}
