/* How often does one rounding give another result than two? */
#include <math.h>
#include <stdio.h>

// ANCHOR: main
int main(void)
{
    int differ = 0;
    for (int i = 1; i <= 1000000; i++) {
        float x = (float)i / 1000.0f;
        volatile float product = 3.0f * x * x; /* round here */
        float separate = product + (x + x) + 1.0f;
        float fused = fmaf(3.0f * x, x, x + x) + 1.0f;
        if (separate != fused && differ++ == 0)
            printf("x = %.9g\nseparate  %.9g\nfused     %.9g\nexact     %.9f\n",
                   x, separate, fused, 3.0 * x * x + 2.0 * x + 1.0);
    }
    printf("%d of 1000000 results differ\n", differ);
}
// ANCHOR_END: main
