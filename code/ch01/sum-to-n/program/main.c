#include <stdio.h>
#include <stdlib.h>

int sum_to(int n);

int main(int argc, char **argv)
{
    int n = argc > 1 ? atoi(argv[1]) : 100;
    printf("%d\n", sum_to(n));
}
