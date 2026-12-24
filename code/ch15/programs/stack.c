/* A list that is long, and an error message that is never printed. */
#include <stdio.h>
#include <stdlib.h>
#ifndef APART
#define APART
#endif

// ANCHOR: stack
struct node { struct node *next; int value; };

APART static void complain(const struct node *n)
{
    char text[1000];
    snprintf(text, sizeof text, "bad value %d", n->value);
    puts(text);
}

int largest(const struct node *n)
{
    if (!n)
        return 0;
    if (n->value < 0)
        complain(n);
    int rest = largest(n->next);
    return n->value > rest ? n->value : rest;
}
// ANCHOR_END: stack

int main(void)
{
    struct node *list = 0;
    for (int i = 0; i < 20000; i++) {
        struct node *n = malloc(sizeof *n);
        if (!n)
            return 1;
        *n = (struct node){list, i};
        list = n;
    }
    printf("%d\n", largest(list));
}
