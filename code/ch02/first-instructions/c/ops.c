// ANCHOR: add
int add(int a, int b)
{
    return a + b;
}
// ANCHOR_END: add

// ANCHOR: memory
int load(const int *p)
{
    return *p;
}

void store(int *p, int value)
{
    *p = value;
}
// ANCHOR_END: memory

// ANCHOR: address
struct point { int x, y, z; };

int field(const struct point *p)
{
    return p->z;
}

int element(const int *a, long i)
{
    return a[i];
}

int field_of_element(const struct point *a, long i)
{
    return a[i].z;
}
// ANCHOR_END: address

// ANCHOR: branch
void count_zero(int x, int *count)
{
    if (x == 0)
        *count = *count + 1;
}

int larger(int a, int b)
{
    return a > b ? a : b;
}
// ANCHOR_END: branch

// ANCHOR: widen
int from_signed(const signed char *p)
{
    return *p;
}

int from_unsigned(const unsigned char *p)
{
    return *p;
}
// ANCHOR_END: widen

// ANCHOR: area
int area(int width, int height)
{
    int result = width * height;
    return result;
}
// ANCHOR_END: area

// ANCHOR: total
int total(const int *a, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i];
    return sum;
}
// ANCHOR_END: total
