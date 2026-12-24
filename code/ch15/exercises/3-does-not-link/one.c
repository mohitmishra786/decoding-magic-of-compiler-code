#include "half.h"
int (*address_in_two(void))(int);
int two(int x);

int main(void)
{
    return !(half(8) + two(8) == 8 && address_in_two() == half);
}
