/* Exercise 3: median() should return the middle value of n run times. This
 * version returns the mean, and one slow run moves the mean a lot. For an
 * even n, return the lower one of the two middle values. The function must
 * not change the caller's array. n is from 1 to 1000. */
double median(const double *ns, int n)
{
    double sum = 0;
    for (int i = 0; i < n; i++)
        sum += ns[i];
    return sum / n;
}
