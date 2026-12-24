/* Exercise 2: join() writes words one after the other, with a space behind
 * each. strcat() looks for the end of `out` every time, so twice as many words
 * take four times as long. Write each byte once, without strcat() and without
 * strlen(out). */
#include <stddef.h>
#include <string.h>

void join(char *out, const char *const *words, size_t n)
{
    *out = 0;
    for (size_t i = 0; i < n; i++) {
        strcat(out, words[i]);
        strcat(out, " ");
    }
}
