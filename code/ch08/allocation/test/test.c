#include "check.h"
int through_heap(int), through_heap_rs(int);
int *new_box(int);

int main(void)
{
    for (int i = -1000; i < 1000; i++) {
        CHECK_SAME(through_heap(i), i + 1, i);
        CHECK_SAME(through_heap_rs(i), i + 1, i);
        int *box = new_box(i);
        CHECK_SAME(*box, i + 1, i);
        free(box);
    }
    puts("ok");
}
