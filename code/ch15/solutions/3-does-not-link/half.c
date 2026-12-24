/* In C, `inline` alone defines a body that the compiler may use, and no function for
 * the linker. This line asks for the function, in one file only. Every caller that
 * is not inlined finds it, and so does every pointer.
 *
 * Common wrong answer: static inline in the header. It links, and each file then has
 * a function of its own with its own address. That is fine for most programs, and
 * not for this one. In C++, inline alone does what is wanted here. */
#include "half.h"
extern inline int half(int x);
