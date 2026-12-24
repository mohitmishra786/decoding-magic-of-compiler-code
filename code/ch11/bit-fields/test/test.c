#include "check.h"
struct packed_state { unsigned ready : 1; unsigned mode : 3; unsigned count : 12; };
struct plain_state { unsigned char ready, mode; unsigned short count; };
void set_mode_packed(struct packed_state *, unsigned), set_mode_plain(struct plain_state *, unsigned);
unsigned count_packed(const struct packed_state *), count_plain(const struct plain_state *);

int main(void)
{
    CHECK_SAME(sizeof(struct packed_state), sizeof(struct plain_state), 0);
    for (unsigned i = 0; i < 4096; i++) {
        struct packed_state a = {1, 0, i};
        struct plain_state b = {1, 0, (unsigned short)i};
        set_mode_packed(&a, i);
        set_mode_plain(&b, i);
        CHECK_SAME(a.mode, i & 7, i);
        CHECK_SAME(b.mode, i & 7, i);
        CHECK_SAME(a.ready, 1, i);
        CHECK_SAME(count_packed(&a), i, i);
        CHECK_SAME(count_plain(&b), i, i);
    }
    puts("ok");
}
