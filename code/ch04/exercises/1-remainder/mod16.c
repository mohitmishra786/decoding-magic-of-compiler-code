/* Exercise 1: compute x % 16 for signed x with +, - and bit operations.
 * No / and no %, no branch and no loop. This first attempt is right for
 * unsigned numbers. Find an x for which it is wrong, then repair it. */
int mod16(int x)
{
    return x & 15;
}
