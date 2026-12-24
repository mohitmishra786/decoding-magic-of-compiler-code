/* Exercise 3: a sum of squares over floats. The compiler has to add in the
 * order of the source, so it handles one element at a time. Allow another
 * order in the source, for this loop only and without a compiler option. The
 * test uses whole numbers, for which every order gives the same sum. */
float squares(const float *a, int n)
{
    float sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i] * a[i];
    return sum;
}
