/* The address of a member of a packed struct. */
#include <stdio.h>

// ANCHOR: member
struct __attribute__((packed)) entry {
    char kind;
    int value;
};

__attribute__((noinline))
void add_one(int *p)
{
    *p += 1;
}

int main(void)
{
    struct entry e[4] = {{'a', 41}, {'b', 42}, {'c', 43}, {'d', 44}};
    for (int i = 0; i < 4; i++)
        add_one(&e[i].value);
    printf("%d\n", e[0].value);
}
// ANCHOR_END: member
