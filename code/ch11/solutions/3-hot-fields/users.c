/* The search needs the ids only. In an array of their own, 16 ids share a line, so
 * 1000 ids take 63 lines. The names stay in a second array and are read once a
 * user is found.
 *
 * Common wrong answer: a shorter name. It helps a little and breaks long names. */
#include <stdint.h>
#include <string.h>

void touch(const void *address);

enum { MOST = 1000, NAME = 60 };

static _Alignas(64) uint32_t ids[MOST];
static char names[MOST][NAME];
static int count;

void add(uint32_t id, const char *name)
{
    ids[count] = id;
    strncpy(names[count], name, NAME - 1);
    count++;
}

int find(uint32_t id)
{
    for (int i = 0; i < count; i++) {
        touch(&ids[i]);
        if (ids[i] == id)
            return i;
    }
    return -1;
}

const char *name_of(int index)
{
    return names[index];
}
