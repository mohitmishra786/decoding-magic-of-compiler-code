/* The arithmetic of a hash is meant to wrap around. unsigned does that in C, and int has
 * no meaning there. An unsigned number is never negative, so the correction disappears.
 *
 * The name in the test has the 32-bit hash 0x80000000, the smallest int. Its opposite does
 * not exist as an int. At run time -hash gives the same negative number again.
 *
 * Common wrong answer: abs(hash). The standard gives it no meaning for the smallest int
 * either. hash & 0x7FFFFFFF repairs the range, and the overflow in the loop is still
 * there. The sanitizer build of the test reports it.
 *
 * The slot of some names changes with this repair. If a file on a disk depends on the old
 * numbers, the old formula has to be kept, with unsigned arithmetic. */
int slot(const char *name, int slots)
{
    unsigned hash = 0;
    for (; *name; name++)
        hash = 31 * hash + (unsigned char)*name;
    return (int)(hash % (unsigned)slots);
}
