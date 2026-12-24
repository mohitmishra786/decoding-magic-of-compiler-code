/* Exercise 3: this header is included by two files. At -O2 the program links, and at
 * -O0 it does not. Repair it, so that it links at every level, and so that half()
 * has the same address in both files. You may change half.h and half.c. */
#ifndef HALF_H
#define HALF_H

inline int half(int x)
{
    return x / 2;
}

#endif
