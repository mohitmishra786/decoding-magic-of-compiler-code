/* Exercise 1: run() calls apply() through the table for every element, or
 * guesses the target and keeps the call as a second way. No class derives from
 * Gain, and none will. Tell the compiler, so that no indirect call is left. */
struct Filter {
    virtual unsigned apply(unsigned x) const = 0;
    virtual ~Filter() = default;
};

struct Gain : Filter {
    unsigned factor;
    explicit Gain(unsigned factor) : factor(factor) {}
    unsigned apply(unsigned x) const override { return x * factor; }
};

void run(const Gain &gain, unsigned *a, int n)
{
    for (int i = 0; i < n; i++)
        a[i] = gain.apply(a[i]);
}

extern "C" void run_gain(unsigned factor, unsigned *a, int n)
{
    Gain gain(factor);
    run(gain, a, n);
}
