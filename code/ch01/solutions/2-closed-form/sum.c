/* The sum of 1 to n is n * (n + 1) / 2. For n = 65535 the sum is 2147450880
 * and fits into an int, but the product is twice as large and does not. So
 * the product is computed in 64 bits. A negative n gives an empty sum.
 *
 * Common wrong answer: n * (n + 1) / 2 in int. It overflows from n = 46341
 * on, and the sanitizer build reports it. */
int sum_to(int n)
{
    if (n < 1)
        return 0;
    return (int)((long long)n * (n + 1) / 2);
}
