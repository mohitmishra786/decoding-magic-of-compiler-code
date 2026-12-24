/* Exercise 2: this benchmark should time hash() for a short string. The
 * compilers know the string. Clang 23.1 computes the hash itself, and run()
 * returns a constant. GCC 16.2 writes a loop for this one string. Repair run()
 * so that both compute the hash of a string that they do not know.
 * hash() stays as it is, and the result of run() too. */
#include <stdint.h>

static uint32_t hash(const char *s)
{
    uint32_t h = 2166136261u;
    while (*s)
        h = (h ^ (unsigned char)*s++) * 16777619u;
    return h;
}

uint32_t run(void)
{
    return hash("compiler");
}
