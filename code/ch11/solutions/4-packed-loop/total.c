/* In the packed struct the numbers lie 5 bytes apart, and a vector load reads
 * neighbours. Two arrays need the same 5 bytes per sale without any padding, and
 * the numbers become neighbours.
 *
 * Common wrong answer: removing packed. The loop is fast again, and each sale
 * takes 8 bytes. */
#include <stdint.h>
#include <stddef.h>

enum { MOST = 1000 };

static struct {
    uint32_t cents[MOST];
    char kind[MOST];
} sales;

size_t bytes(void)
{
    return sizeof sales;
}

void set(int i, char kind, uint32_t cents)
{
    sales.kind[i] = kind;
    sales.cents[i] = cents;
}

char kind_of(int i)
{
    return sales.kind[i];
}

uint32_t total(int n)
{
    uint32_t sum = 0;
    for (int i = 0; i < n; i++)
        sum += sales.cents[i];
    return sum;
}
