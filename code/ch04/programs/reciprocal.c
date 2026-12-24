/* How often does x * (1/3) differ from x / 3 for floats? */
#include <stdio.h>

// ANCHOR: main
int main(void)
{
    volatile float third = 1.0f / 3.0f; /* hide it from the optimiser */
    int differ = 0, first = 0;
    for (int i = 1; i <= 1000000; i++) {
        float x = (float)i;
        if (x * third != x / 3.0f) {
            differ++;
            if (!first)
                first = i;
        }
    }
    printf("%d of 1000000 results differ, the first at x = %d\n",
           differ, first);
    float x = (float)first;
    printf("x / 3 = %.9g, x * (1/3) = %.9g\n", x / 3.0f, x * third);
}
// ANCHOR_END: main
