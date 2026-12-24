// ANCHOR: types
struct packed_state {
    unsigned ready : 1;
    unsigned mode : 3;
    unsigned count : 12;
};

struct plain_state {
    unsigned char ready;
    unsigned char mode;
    unsigned short count;
};
// ANCHOR_END: types

// ANCHOR: set
void set_mode_packed(struct packed_state *s, unsigned mode)
{
    s->mode = mode & 7;
}

void set_mode_plain(struct plain_state *s, unsigned mode)
{
    s->mode = mode & 7;
}

unsigned count_packed(const struct packed_state *s)
{
    return s->count;
}

unsigned count_plain(const struct plain_state *s)
{
    return s->count;
}
// ANCHOR_END: set
