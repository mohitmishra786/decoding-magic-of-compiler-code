/* && promises that the second comparison happens only if the first one is true. The
 * second one loads two more members, and the compiler may not load them too early,
 * because the pointers might lead to nothing behind the first member. & always computes
 * both sides, and the source then allows all four loads.
 *
 * Common wrong answer: __builtin_expect. It changes which side of the jump comes first,
 * and the jump stays.
 *
 * & gives the same result only because each comparison is 0 or 1. For p & p->ready the
 * && has to stay, since the second side needs the first one. */
struct range { int low, high; };

int overlap(const struct range *p, const struct range *q)
{
    return (p->low <= q->high) & (q->low <= p->high);
}
