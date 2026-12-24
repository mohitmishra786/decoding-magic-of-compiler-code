// ANCHOR: constant
__attribute__((noinline))
static int power(int base, int exponent)
{
    int result = 1;
    for (int i = 0; i < exponent; i++)
        result *= base;
    return result;
}

int volume(int x)
{
    return power(x, 3) + 1;
}
// ANCHOR_END: constant

// ANCHOR: member
struct file { int users; char *name; };

__attribute__((noinline))
static int weight(const struct file *f)
{
    return f->users * 7;
}

int two_files(const struct file *a, const struct file *b)
{
    return weight(a) + weight(b);
}
// ANCHOR_END: member
