/* Exercise 1: length() is strlen() in another file. This function calls it
 * once for every character. Change it so that it calls length() once. */
#include <stddef.h>

size_t length(const char *s);

void upper(char *s)
{
    for (size_t i = 0; i < length(s); i++)
        if (s[i] >= 'a' && s[i] <= 'z')
            s[i] = (char)(s[i] - 'a' + 'A');
}
