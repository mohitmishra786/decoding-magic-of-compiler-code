/* Exercise 3: the search reads one member of each user, and touches a new cache
 * line for each. touch() counts the lines in a model of the first-level cache.
 * Change the layout so that searching 1000 users misses at most 100 times. Keep
 * add(), find() and name_of() as the interface. */
#include <stdint.h>
#include <string.h>

void touch(const void *address);

enum { MOST = 1000 };

struct user {
    uint32_t id;
    char name[60];
};

static _Alignas(64) struct user users[MOST];
static int count;

void add(uint32_t id, const char *name)
{
    users[count].id = id;
    strncpy(users[count].name, name, sizeof users[count].name - 1);
    count++;
}

int find(uint32_t id)
{
    for (int i = 0; i < count; i++) {
        touch(&users[i].id);
        if (users[i].id == id)
            return i;
    }
    return -1;
}

const char *name_of(int index)
{
    return users[index].name;
}
