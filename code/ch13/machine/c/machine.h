#include <stdbool.h>

// ANCHOR: types
enum { SET, ADD, TRIPLE, ODD, HALF, LESS, JUMP_IF, JUMP, HALT };

struct step {
    unsigned char op, a, b, c;
    int number;
};
// ANCHOR_END: types

bool checked_add(long a, long b, long *sum);
bool checked_triple(long a, long *result);
long run(const struct step *program, long limit);
