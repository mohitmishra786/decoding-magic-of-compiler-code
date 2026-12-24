/* Exercise 2: the loop loads and stores *found in every round, because a[i]
 * might be the same object. Change the function so that GCC and Clang vectorise
 * the loop, and leave the parameter list as it is. */
void count_equal(int *found, const int *a, int n, int value)
{
    *found = 0;
    for (int i = 0; i < n; i++)
        if (a[i] == value)
            ++*found;
}
