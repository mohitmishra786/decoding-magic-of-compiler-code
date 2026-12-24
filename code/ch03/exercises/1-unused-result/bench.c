/* Exercise 1: this benchmark should time the sum of squares of an array. At
 * -O2 it times an empty function. Repair it without volatile variables, so
 * that the multiplications stay in the assembly of run(). Keep run() free of
 * a return value. */
void run(const int *a, int n)
{
    unsigned sum = 0;
    for (int i = 0; i < n; i++)
        sum += (unsigned)a[i] * (unsigned)a[i];
    (void)sum;
}
