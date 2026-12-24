/* The template makes one copy of run() for each type. Inside a copy the type is
 * known, the classes are final, and the call is inlined. The price is one loop
 * in the program for each type.
 *
 * Common wrong answer: static_cast<const Gain &>(filter) in run(). It is correct
 * for one caller and undefined for the other. */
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

template <class AnyFilter>
__attribute__((noinline))
void run(const AnyFilter &filter, unsigned *a, int n)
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
