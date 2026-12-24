#include <stdio.h>

// ANCHOR: handler
static int (*action)(void);

static int erase(void)
{
    return puts("everything is erased");
}

void allow_erase(void)
{
    action = erase;
}

int run(void)
{
    return action();
}
// ANCHOR_END: handler
