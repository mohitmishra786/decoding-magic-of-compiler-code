/* Exercise 2: slot() gives the place of a name in a hash table with `slots` places, from 0
 * to slots - 1. It has worked for years. For the name in the test it returns a negative
 * number. Find out why, and repair it. */
int slot(const char *name, int slots)
{
    int hash = 0;
    for (; *name; name++)
        hash = 31 * hash + (unsigned char)*name;
    if (hash < 0)
        hash = -hash;
    return hash % slots;
}
