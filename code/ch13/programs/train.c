/* A short run of the interpreter that collects a profile. */
#include <stdio.h>
#include "../machine/c/machine.h"
#include "../machine/c/collatz.h"

int main(void)
{
    printf("%ld\n", run(collatz, 3000));
}
