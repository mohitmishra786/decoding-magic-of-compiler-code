/* Exercise 2: this loop stores only where the mask is not zero. For the plain
 * x86-64 and Arm64 targets GCC and Clang keep it scalar. Change it so that both
 * vectorise it. The arrays do not overlap, and no other thread uses them. */
void fill_masked(unsigned *restrict a, const unsigned *restrict mask,
                 unsigned value, int n)
{
    for (int i = 0; i < n; i++)
        if (mask[i] != 0)
            a[i] = value;
}
