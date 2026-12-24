// ANCHOR: pair
#include <string.h>

int count_spaces(const char *s)
{
    int spaces = 0;
    for (size_t i = 0; i < strlen(s); i++)
        if (s[i] == ' ')
            spaces++;
    return spaces;
}

void replace_spaces(char *s)
{
    for (size_t i = 0; i < strlen(s); i++)
        if (s[i] == ' ')
            s[i] = '_';
}
// ANCHOR_END: pair

// ANCHOR: once
void replace_once(char *s)
{
    size_t length = strlen(s);
    for (size_t i = 0; i < length; i++)
        if (s[i] == ' ')
            s[i] = '_';
}
// ANCHOR_END: once
