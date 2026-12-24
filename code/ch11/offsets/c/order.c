#include <stddef.h>

// ANCHOR: pair
struct by_topic {
    char kind;
    double price;
    char currency;
    int amount;
};

struct by_size {
    double price;
    int amount;
    char kind;
    char currency;
};
// ANCHOR_END: pair

// ANCHOR: sums
double total_by_topic(const struct by_topic *a, int n)
{
    double sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i].price;
    return sum;
}

double total_by_size(const struct by_size *a, int n)
{
    double sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i].price;
    return sum;
}
// ANCHOR_END: sums

size_t size_by_topic(void) { return sizeof(struct by_topic); }
size_t size_by_size(void) { return sizeof(struct by_size); }
