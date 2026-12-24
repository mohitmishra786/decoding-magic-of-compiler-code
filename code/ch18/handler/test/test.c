#include "check.h"
void allow_erase(void);
int run(void);

int main(void)
{
    allow_erase();
    if (run() < 0)
        return 1;
    puts("ok");
}
