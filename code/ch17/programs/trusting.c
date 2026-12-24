/* An operation that no case handles. */
#include <stdio.h>
#include <stdlib.h>
int step(int, int), step_trusting(int, int);

int main(int argc, char **argv)
{
    int op = argc > 1 ? atoi(argv[1]) : 0;
    printf("step: %d\n", step(op, 10));
    fflush(stdout);
    printf("step_trusting: %d\n", step_trusting(op, 10));
}
