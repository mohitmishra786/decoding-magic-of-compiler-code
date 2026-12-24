/* Exercise 3: run() accepts any filter, and other files may add their own
 * classes. Most of the time the filter is a Gain. Keep the interface, and give
 * the program a vector loop for that case. */
struct Filter {
    virtual unsigned apply(unsigned x) const = 0;
    virtual ~Filter() = default;
};

struct Gain final : Filter {
    unsigned factor;
    explicit Gain(unsigned factor) : factor(factor) {}
    unsigned apply(unsigned x) const override { return x * factor; }
};

struct Mask final : Filter {
    unsigned bits;
    explicit Mask(unsigned bits) : bits(bits) {}
    unsigned apply(unsigned x) const override { return x ^ bits; }
};

extern "C" void run(const Filter *filter, unsigned *a, int n)
{
    for (int i = 0; i < n; i++)
        a[i] = filter->apply(a[i]);
}

extern "C" Filter *new_gain(unsigned factor) { return new Gain(factor); }
extern "C" Filter *new_mask(unsigned bits) { return new Mask(bits); }
extern "C" void drop(Filter *filter) { delete filter; }
