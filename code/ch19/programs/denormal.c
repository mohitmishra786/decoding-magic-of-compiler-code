/* Two small numbers that are not equal. Their difference is smaller than the smallest
 * normal double. */
#include <stdio.h>

int main(void)
{
    volatile double a = 2.5e-308, b = 2.4e-308;
    double difference = a - b;
    printf("%s, difference %g\n", a == b ? "equal" : "not equal", difference);
}
