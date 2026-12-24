/* Exercise 2: another part of the program may change `gain` at any time, so it
 * is volatile. This loop reads it for every element and stays scalar. One value
 * for the whole call is enough. Change the function so that GCC and Clang
 * vectorise the loop. Leave the declaration of gain alone. */
extern volatile unsigned gain;

void amplify(unsigned *a, int n)
{
    for (int i = 0; i < n; i++)
        a[i] *= gain;
}
