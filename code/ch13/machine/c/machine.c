#include "machine.h"

// ANCHOR: run
long run(const struct step *program, long limit)
{
    long r[8] = {limit};
    for (int at = 0;;) {
        struct step s = program[at++];
        switch (s.op) {
        case SET:     r[s.a] = s.number; break;
        case ADD:
            if (!checked_add(r[s.b], r[s.c], &r[s.a]))
                return -1;
            break;
        case TRIPLE:
            if (!checked_triple(r[s.b], &r[s.a]))
                return -1;
            break;
        case ODD:     r[s.a] = r[s.b] & 1; break;
        case HALF:    r[s.a] = r[s.b] >> 1; break;
        case LESS:    r[s.a] = r[s.b] < r[s.c]; break;
        case JUMP_IF: if (r[s.a]) at = s.number; break;
        case JUMP:    at = s.number; break;
        case HALT:    return r[s.a];
        default:      return -2;
        }
    }
}
// ANCHOR_END: run
