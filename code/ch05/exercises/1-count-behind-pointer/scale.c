/* Exercise 1: GCC and Clang do not vectorise this loop. The number of rounds
 * is read through a pointer. Find out what that means for the compiler, and
 * change the function so that both use vector instructions. Callers never
 * place *n inside the array. */
void triple(unsigned *a, const unsigned *n)
{
    for (unsigned i = 0; i < *n; i++)
        a[i] *= 3;
}
