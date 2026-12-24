/* The offsets of the two orders, from the compiler itself. */
#include <stddef.h>
#include <stdio.h>

struct by_topic { char kind; double price; char currency; int amount; };
struct by_size { double price; int amount; char kind; char currency; };

struct by_topic topic;
struct by_size size;

#define SHOW(type, member) \
    printf("%-16s %-9s offset %2zu, %zu bytes\n", #type, #member, \
           offsetof(struct type, member), sizeof(((struct type *)0)->member))

int main(void)
{
    SHOW(by_topic, kind);
    SHOW(by_topic, price);
    SHOW(by_topic, currency);
    SHOW(by_topic, amount);
    SHOW(by_size, price);
    SHOW(by_size, amount);
    SHOW(by_size, kind);
    SHOW(by_size, currency);
}
