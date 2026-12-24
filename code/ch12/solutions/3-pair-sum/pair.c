/* Start with the smallest and the largest element. If their sum is too small, the
 * smallest cannot be in any pair, because it already had the best partner. If the
 * sum is too large, the same holds for the largest. Each step removes one element
 * and reads two.
 *
 * Common wrong answer: a binary search for each element. It is correct and reads
 * about n * log2(n) elements, which is more than the limit. */
#include <stdbool.h>

int at(int i);

bool has_pair(int n, int sum)
{
    int low = 0, high = n - 1;
    while (low < high) {
        int s = at(low) + at(high);
        if (s == sum)
            return true;
        if (s < sum)
            low++;
        else
            high--;
    }
    return false;
}
