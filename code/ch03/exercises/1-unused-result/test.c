/* The check reads the assembly of run(). This part only calls it. */
#include "check.h"
void run(const int *, int);

int main(void)
{
    static int a[1000];
    for (int i = 0; i < 1000; i++)
        a[i] = (int)check_input(i);
    run(a, 1000);
    return 0;
}
