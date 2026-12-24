/* Nothing reads sum, so the loop has no effect that a program could observe
 * and the compiler deletes it. The empty asm statement takes sum as an input.
 * The compiler does not look inside it and must have the value ready in a
 * register.
 *
 * Common wrong answer: (void)sum. It silences the warning, and the optimiser
 * ignores it. A volatile sum keeps the loop, and it also adds a load and a
 * store to each round, so the benchmark times something else. */
void run(const int *a, int n)
{
    unsigned sum = 0;
    for (int i = 0; i < n; i++)
        sum += (unsigned)a[i] * (unsigned)a[i];
    __asm__ volatile("" : : "r"(sum));
}
