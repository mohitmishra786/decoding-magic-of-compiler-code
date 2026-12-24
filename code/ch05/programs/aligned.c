/* A cast that promises an alignment the data does not have. */
#include <stdio.h>

// ANCHOR: aligned
typedef float vec4 __attribute__((vector_size(16)));

__attribute__((noinline))
float first_lanes(const float *a)
{
    vec4 v = *(const vec4 *)a;
    return v[0] + v[1] + v[2] + v[3];
}
// ANCHOR_END: aligned

int main(void)
{
    static _Alignas(16) const float a[5] = {1, 2, 3, 4, 5};
    printf("%.0f\n", first_lanes(a));
    fflush(stdout);
    printf("%.0f\n", first_lanes(a + 1));
}
