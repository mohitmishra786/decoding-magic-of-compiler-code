/* Exercise 1: read_field() copies a field out of a packet. The offset and the length come
 * from the network, so both can be anything. The function returns -1 for a field that is
 * not completely inside of the packet, and the number of copied bytes otherwise.
 *
 * With GCC and Clang at -O2 a certain length gets past the test. Repair it without a
 * larger type and without an option for the compiler. */
#include <string.h>

int read_field(unsigned char *to, const unsigned char *packet, int size,
               int offset, int length)
{
    if (offset < 0 || length < 0 || offset + length < offset || offset + length > size)
        return -1;
    memcpy(to, packet + offset, (size_t)length);
    return length;
}
