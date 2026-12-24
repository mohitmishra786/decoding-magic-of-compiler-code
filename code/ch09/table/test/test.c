#include "check.h"
int table_slots(void);

int main(void)
{
    CHECK_SAME(table_slots(), 1 + 1 + 16, 0);
    puts("ok");
}
