/* A program with its own memset. The size is volatile, so that GCC does not write
 * the 99 bytes directly and really calls the function. */
#include <stddef.h>
#include <stdio.h>

// ANCHOR: own
void *memset(void *to, int byte, size_t n)
{
    unsigned char *p = to;
    for (size_t i = 0; i < n; i++)
        p[i] = (unsigned char)byte;
    return to;
}
// ANCHOR_END: own

int main(void)
{
    char text[100];
    volatile size_t size = 99;
    memset(text, 'x', size);
    text[99] = 0;
    printf("%.10s\n", text);
}
