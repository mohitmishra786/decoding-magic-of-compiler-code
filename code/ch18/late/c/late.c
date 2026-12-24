#include <stddef.h>

// ANCHOR: age
struct user { int id, age; };

int age(const struct user *u)
{
    int years = u->age;
    if (u == NULL)
        return -1;
    return years;
}
// ANCHOR_END: age

// ANCHOR: share
int share(int sum, int people)
{
    int each = sum / people;
    if (people == 0)
        return -1;
    return each;
}
// ANCHOR_END: share

// ANCHOR: right
int age_checked(const struct user *u)
{
    if (u == NULL)
        return -1;
    return u->age;
}
// ANCHOR_END: right
