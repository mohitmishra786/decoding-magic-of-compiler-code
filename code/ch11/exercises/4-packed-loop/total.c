/* Exercise 4: someone packed struct sale to save memory. total() then lost its
 * vector instructions. Bring them back, and keep 5 bytes per sale in total. The
 * functions keep their names and arguments. */
#include <stdint.h>
#include <stddef.h>

enum { MOST = 1000 };

struct __attribute__((packed)) sale {
    char kind;
    uint32_t cents;
};

static struct sale sales[MOST];

size_t bytes(void)
{
    return sizeof sales;
}

void set(int i, char kind, uint32_t cents)
{
    sales[i].kind = kind;
    sales[i].cents = cents;
}

char kind_of(int i)
{
    return sales[i].kind;
}

uint32_t total(int n)
{
    uint32_t sum = 0;
    for (int i = 0; i < n; i++)
        sum += sales[i].cents;
    return sum;
}
