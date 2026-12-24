#include <stdio.h>
unsigned bit(unsigned), bit_32(void);

int main(void)
{
    unsigned other = bit(5);
    printf("bit(32) %u, bit_32() %u\n", bit(32), bit_32() + 0 * other);
}
