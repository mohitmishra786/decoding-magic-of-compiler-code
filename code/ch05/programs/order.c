/* The same numbers added in order and in 8 separate sums. */
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv)
{
    int n = argc > 1 ? atoi(argv[1]) : 10000000;
    // ANCHOR: order
    float in_order = 0, lanes[8] = {0}, in_lanes = 0;
    for (int i = 0; i < n; i++) {
        in_order += 0.1f;
        lanes[i % 8] += 0.1f;
    }
    for (int k = 0; k < 8; k++)
        in_lanes += lanes[k];
    // ANCHOR_END: order
    printf("exact    %.1f\n", n * (double)0.1f);
    printf("in order %.1f\n", in_order);
    printf("in lanes %.1f\n", in_lanes);
}
