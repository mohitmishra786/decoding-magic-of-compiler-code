// ANCHOR: factorial
unsigned factorial(unsigned n)
{
    if (n == 0)
        return 1;
    return n * factorial(n - 1);
}

unsigned factorial_tail(unsigned n, unsigned product)
{
    if (n == 0)
        return product;
    return factorial_tail(n - 1, n * product);
}
// ANCHOR_END: factorial

// ANCHOR: fibonacci
unsigned fibonacci(unsigned n)
{
    if (n < 2)
        return n;
    return fibonacci(n - 1) + fibonacci(n - 2);
}

unsigned fibonacci_loop(unsigned n)
{
    unsigned a = 0, b = 1;
    while (n--) {
        unsigned c = a + b;
        a = b;
        b = c;
    }
    return a;
}
// ANCHOR_END: fibonacci
