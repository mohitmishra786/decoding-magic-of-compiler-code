/* Eight independent sums, joined at the end. The source now says that a[0],
 * a[8], a[16] and so on are added to each other first, and the compiler can
 * keep the eight sums in vector registers without changing any result.
 *
 * Common wrong answer: two loops over blocks with one shared sum. The order of
 * the additions is then still the old one. */
float squares(const float *a, int n)
{
    float lanes[8] = {0}, sum = 0;
    int i = 0;
    for (; i + 8 <= n; i += 8)
        for (int k = 0; k < 8; k++)
            lanes[k] += a[i + k] * a[i + k];
    for (; i < n; i++)
        sum += a[i] * a[i];
    for (int k = 0; k < 8; k++)
        sum += lanes[k];
    return sum;
}
