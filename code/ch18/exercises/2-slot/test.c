#include "check.h"
int slot(const char *, int);

int main(void)
{
    static const char *const names[] = {"", "a", "compiler", "polygenelubricants",
                                        "a name that is a little longer than the others"};
    for (int i = 0; i < 5; i++)
        for (int slots = 1; slots < 2000; slots++) {
            int s = slot(names[i], slots);
            if (s < 0 || s >= slots) {
                printf("%s: slot %d of %d\n", names[i], s, slots);
                return 1;
            }
        }
    unsigned used[8] = {0};
    for (int i = 0; i < 8000; i++) {
        char name[16];
        snprintf(name, sizeof name, "n%d", i);
        used[slot(name, 8)]++;
    }
    for (int i = 0; i < 8; i++)
        if (used[i] < 500)
            return 2; /* the names are not spread over the slots */
    return 0;
}
