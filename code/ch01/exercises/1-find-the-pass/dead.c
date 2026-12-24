/* Exercise 1: the optimiser of Clang removes the first store to *p, but
 * not in its first pass. Write the name of the pass that removes it into
 * answer.txt, as Clang prints it. This command shows the function after
 * every pass that changes it:
 *
 *   clang -O2 -S -o /dev/null dead.c -mllvm -print-changed=quiet
 */
void set(int *p, int *q, int flag)
{
    *p = 1;
    if (flag)
        *q = 5;
    *p = 2;
}
