/* Run the inner loop of total_words up to the very end of the text. */
#include "../words/c/words.c"
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    const char line[] = "100017,4711,1995,2\n";
    size_t size = sizeof line - 1;
    char *text = malloc(size);
    if (!text)
        return 1;
    memcpy(text, line, size);
    printf("%ld\n", words(text, text + size));
    free(text);
}
