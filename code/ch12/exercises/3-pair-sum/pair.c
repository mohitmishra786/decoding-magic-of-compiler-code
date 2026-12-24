/* Exercise 3: is there a pair with the given sum in a sorted array? at() counts the
 * reads. This version reads about n * n / 2 pairs, and no flag changes that. Find
 * an algorithm that reads at most 4 elements per element of the array. */
#include <stdbool.h>

int at(int i);

bool has_pair(int n, int sum)
{
    for (int i = 0; i < n; i++)
        for (int j = i + 1; j < n; j++)
            if (at(i) + at(j) == sum)
                return true;
    return false;
}
