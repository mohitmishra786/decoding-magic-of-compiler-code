// ANCHOR: pair
#include <stdlib.h>

int through_heap(int x)
{
    int *box = malloc(sizeof *box);
    if (!box)
        return x + 1;
    *box = x + 1;
    int result = *box;
    free(box);
    return result;
}

int *new_box(int x)
{
    int *box = malloc(sizeof *box);
    if (box)
        *box = x + 1;
    return box;
}
// ANCHOR_END: pair
