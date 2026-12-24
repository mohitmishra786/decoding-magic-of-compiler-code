/* Exercise 2: GCC 16.2 keeps the loop in this function at -O2. Rewrite the
 * function so that neither compiler has a loop left. The result must stay
 * right for every n from -5 to 65535, and no int may overflow on the way. */
int sum_to(int n)
{
    int sum = 0;
    for (int i = 1; i <= n; i++)
        sum += i;
    return sum;
}
