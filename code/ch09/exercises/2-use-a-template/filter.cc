/* Exercise 2: run() works for every filter and does not know which one it
 * gets. Both callers below know the type. Change run() so that each caller
 * gets its own version of the loop. Leave noinline in place. */
struct Filter {
    virtual unsigned apply(unsigned x) const = 0;
    virtual ~Filter() = default;
};

struct Gain final : Filter {
    unsigned factor;
    explicit Gain(unsigned factor) : factor(factor) {}
    unsigned apply(unsigned x) const override { return x * factor; }
};

struct Offset final : Filter {
    unsigned amount;
    explicit Offset(unsigned amount) : amount(amount) {}
    unsigned apply(unsigned x) const override { return x + amount; }
};

__attribute__((noinline))
void run(const Filter &filter, unsigned *a, int n)
{
    for (int i = 0; i < n; i++)
        a[i] = filter.apply(a[i]);
}

extern "C" void run_gain(unsigned factor, unsigned *a, int n)
{
    run(Gain(factor), a, n);
}

extern "C" void run_offset(unsigned amount, unsigned *a, int n)
{
    run(Offset(amount), a, n);
}
