/* A search for the end of a string, 16 bytes at a time. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// ANCHOR: length
typedef unsigned char block[16];

size_t length16(const char *s)
{
    for (size_t at = 0;; at += 16) {
        block b;
        memcpy(b, s + at, 16);
        for (int i = 0; i < 16; i++)
            if (b[i] == 0)
                return at + (size_t)i;
    }
}
// ANCHOR_END: length

int main(void)
{
    char *s = malloc(20);
    strcpy(s, "nineteen characters");
    printf("%zu\n", length16(s));
    free(s);
}
