/* This program compares sounds. An error in the sixth digit does not matter, and
 * speed does. dot() must use vector instructions for its multiplications. */
#include <stdio.h>

float dot(const float *a, const float *b, int n)
{
    float sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i] * b[i];
    return sum;
}

int main(void)
{
    static float a[1000], b[1000];
    for (int i = 0; i < 1000; i++) {
        a[i] = (float)(i % 10);
        b[i] = 0.5f;
    }
    float d = dot(a, b, 1000);
    return !(d > 2249.9f && d < 2250.1f);
}
