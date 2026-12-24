/* Three bytes of padding lie between kind and number. No rule says what they
 * contain, and memcmp compares them as well. Comparing the members never looks at
 * padding.
 *
 * Common wrong answer: memset in front of every use. C17 6.2.6.1 paragraph 6 lets
 * a store to a member change the padding again. */
#include <stdbool.h>
#include <stdint.h>

struct key {
    uint8_t kind;
    uint32_t number;
};

bool equal(const struct key *a, const struct key *b)
{
    return a->kind == b->kind && a->number == b->number;
}
