/* `out` always points to the end, so nobody has to look for it. strlen() reads
 * each word once, and memcpy() copies it once. */
#include <stddef.h>
#include <string.h>

void join(char *out, const char *const *words, size_t n)
{
    for (size_t i = 0; i < n; i++) {
        size_t size = strlen(words[i]);
        memcpy(out, words[i], size);
        out += size;
        *out++ = ' ';
    }
    *out = 0;
}
