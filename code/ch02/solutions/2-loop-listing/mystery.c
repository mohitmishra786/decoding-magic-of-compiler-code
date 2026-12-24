/* The largest element of an array, and at least 0. rdi moves forward by 4
 * bytes until it meets rdx, which is p + n, so rdi is a pointer to int and
 * esi the count. eax starts at 0 and takes the element when it is larger.
 *
 * Common wrong answer: start with p[0]. For an array with only negative
 * numbers the listing returns 0, because eax starts at 0. */
int mystery(const int *p, int n)
{
    int largest = 0;
    for (int i = 0; i < n; i++)
        if (p[i] > largest)
            largest = p[i];
    return largest;
}
