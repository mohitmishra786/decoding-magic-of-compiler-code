/* -ffast-math says something about numbers of type double, and nothing about uint64_t. So
 * the question has to be asked about the bits. A NaN has all eleven bits of the exponent
 * set and a fraction other than 0. Without the sign bit, that is every number above the
 * bits of infinity.
 *
 * Common wrong answer: x != x. The compiler makes 0 of it as well.
 *
 * Another one: *(uint64_t *)&a[i]. It breaks the rule of chapter 10 about types. memcpy
 * costs nothing here. */
#include <stddef.h>
#include <stdint.h>
#include <string.h>

size_t count_missing(const double *a, size_t n)
{
    size_t missing = 0;
    for (size_t i = 0; i < n; i++) {
        uint64_t bits;
        memcpy(&bits, &a[i], sizeof bits);
        missing += (bits & 0x7FFFFFFFFFFFFFFF) > 0x7FF0000000000000;
    }
    return missing;
}
