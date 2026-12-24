/* Exercise 2: two ranges overlap if each starts before the other one ends. The function
 * has two comparisons, and its machine code has a jump between them. Get rid of the
 * jump. Both pointers are always valid. */
struct range { int low, high; };

int overlap(const struct range *p, const struct range *q)
{
    return p->low <= q->high && q->low <= p->high;
}
