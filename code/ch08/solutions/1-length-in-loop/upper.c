/* The compiler must assume that a store to s[i] changes the length, and that
 * length() has effects of its own. We know that no store writes a zero, so the
 * length cannot change, and we compute it once.
 *
 * Common wrong answer: declaring length() as pure. The stores to s remain, so
 * the compiler still has to call it again after each of them. */
#include <stddef.h>

size_t length(const char *s);

void upper(char *s)
{
    size_t n = length(s);
    for (size_t i = 0; i < n; i++)
        if (s[i] >= 'a' && s[i] <= 'z')
            s[i] = (char)(s[i] - 'a' + 'A');
}
