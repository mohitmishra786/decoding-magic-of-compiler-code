/* GCC recognises both loops and calls memset and memcpy, which are the functions
 * themselves. An empty asm statement in the loop has an effect that the compiler
 * does not know. The loop is then no longer a plain copy, and it stays a loop.
 *
 * Common wrong answer: -fno-builtin or -ffreestanding in the build file. Both work, and
 * a real kernel uses the second one. The task excludes them, because the next user of
 * the file may forget the option.
 *
 * Another way is __attribute__((optimize("no-tree-loop-distribute-patterns"))). Only
 * GCC knows it, and its manual recommends the attribute for debugging only. */
#include <stddef.h>
#define KEEP_LOOP __asm__ volatile("")

void *memset(void *to, int byte, size_t n)
{
    unsigned char *p = to;
    for (size_t i = 0; i < n; i++) {
        p[i] = (unsigned char)byte;
        KEEP_LOOP;
    }
    return to;
}

void *memcpy(void *restrict to, const void *restrict from, size_t n)
{
    unsigned char *restrict p = to;
    const unsigned char *restrict q = from;
    for (size_t i = 0; i < n; i++) {
        p[i] = q[i];
        KEEP_LOOP;
    }
    return to;
}
