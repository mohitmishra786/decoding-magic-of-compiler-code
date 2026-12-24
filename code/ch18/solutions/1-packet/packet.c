/* size - offset cannot overflow once offset lies between 0 and size. So the order matters.
 * First the offset is compared with the size, and then the length with what is left.
 *
 * Common wrong answer: offset > size - length. For a negative length the difference can
 * overflow, so it is right only because length < 0 is tested before.
 *
 * Another one: (unsigned)offset + (unsigned)length > (unsigned)size. For two numbers that
 * are not negative the unsigned sum does fit, so this is correct too. It is wrong as soon
 * as a third number is added. __builtin_add_overflow says best what is meant, with GCC and
 * Clang. C23 has ckd_add in stdckdint.h for it. */
#include <string.h>

int read_field(unsigned char *to, const unsigned char *packet, int size,
               int offset, int length)
{
    if (offset < 0 || length < 0 || offset > size || length > size - offset)
        return -1;
    memcpy(to, packet + offset, (size_t)length);
    return length;
}
