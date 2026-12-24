#include <stddef.h>
#include <stdint.h>

// ANCHOR: sum
int64_t sum_range(const int *a, int from, int n)
{
    int64_t sum = 0;
    for (int i = from; i < from + n; i++)
        sum += a[i];
    return sum;
}
// ANCHOR_END: sum

// ANCHOR: smooth
void smooth(int *restrict out, const int *restrict in,
            int width, int height)
{
    for (int y = 1; y < height - 1; y++)
        for (int x = 1; x < width - 1; x++) {
            int at = y * width + x;
            out[at] = (4 * in[at] + in[at - 1] + in[at + 1]
                       + in[at - width] + in[at + width]) / 8;
        }
}
// ANCHOR_END: smooth

// ANCHOR: sort
void shell_sort(int *a, int n)
{
    static const int gaps[] = {701, 301, 132, 57, 23, 10, 4, 1};
    for (int g = 0; g < 8; g++)
        for (int i = gaps[g]; i < n; i++) {
            int value = a[i], j = i;
            for (; j >= gaps[g] && a[j - gaps[g]] > value; j -= gaps[g])
                a[j] = a[j - gaps[g]];
            a[j] = value;
        }
}
// ANCHOR_END: sort
