/* Each access to a volatile object in the source has to happen in the program.
 * One access before the loop is one load, and the copy is an ordinary variable.
 *
 * Common wrong answer: a cast to (unsigned *) in front of the access. Reading
 * a volatile object through another type of pointer is undefined. */
extern volatile unsigned gain;

void amplify(unsigned *a, int n)
{
    unsigned factor = gain;
    for (int i = 0; i < n; i++)
        a[i] *= factor;
}
