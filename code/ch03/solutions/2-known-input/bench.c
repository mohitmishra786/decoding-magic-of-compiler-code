/* The input is as important as the result. "+r"(s) says that the empty asm
 * statement reads s and may change it. After that the compiler cannot know
 * which string s points to, and it has to emit the loop.
 *
 * Common wrong answer: keep only the result alive. The compiler then keeps
 * one instruction that loads the finished constant. */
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
    const char *s = "compiler";
    __asm__ volatile("" : "+r"(s));
    return hash(s);
}
