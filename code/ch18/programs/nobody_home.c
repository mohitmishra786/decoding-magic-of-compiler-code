/* Asks for the age of nobody. */
#include <stdio.h>
struct user;
int age(const struct user *);

int main(void)
{
    printf("age %d\n", age(0));
}
