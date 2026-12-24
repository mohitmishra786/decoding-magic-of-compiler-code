// ANCHOR: squares
unsigned sum_of_squares(unsigned n)
{
    unsigned sum = 0;
    for (unsigned i = 0; i < n; i++)
        sum += i * i;
    return sum;
}
// ANCHOR_END: squares

// ANCHOR: divisors
unsigned multiples(unsigned n, unsigned d)
{
    unsigned count = 0;
    for (unsigned i = 0; i < n; i++)
        count += i % d == 0;
    return count;
}

unsigned multiples_divide(unsigned n, unsigned d)
{
    return n / d + (n % d != 0);
}
// ANCHOR_END: divisors
