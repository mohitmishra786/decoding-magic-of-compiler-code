#include <stdlib.h>
#include <string.h>

// ANCHOR: part
struct buffer { char *data; size_t used, size; };

int append(struct buffer *b, const char *text, size_t n)
{
    if (n == 0)
        return 0;
    while (b->size - b->used < n) {
        size_t more = b->size ? 2 * b->size : 64;
        char *data = realloc(b->data, more);
        if (!data)
            return -1;
        b->data = data;
        b->size = more;
    }
    memcpy(b->data + b->used, text, n);
    b->used += n;
    return 0;
}

int append_two(struct buffer *b, const char *s, size_t n,
               const char *t, size_t m)
{
    return append(b, s, n) || append(b, t, m);
}
// ANCHOR_END: part
