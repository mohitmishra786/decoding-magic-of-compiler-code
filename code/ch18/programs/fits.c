/* A buffer of 1000 bytes with 10 in use, and a request for a huge number. */
#include <limits.h>
#include <stdio.h>
int is_last(int), fits(int, int, int), fits_builtin(int, int, int);

int main(void)
{
    printf("is_last %d, fits %d, fits_builtin %d\n",
           is_last(INT_MAX), fits(10, INT_MAX, 1000), fits_builtin(10, INT_MAX, 1000));
}
