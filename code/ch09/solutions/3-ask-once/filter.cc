/* The type of the object cannot change between two rounds, so one test in front
 * of the loop is enough. Behind the test the class is known and final, the call
 * is inlined, and the loop can be vectorised. Other filters take the old way.
 *
 * Common wrong answer: the same test inside the loop. The call may then be
 * inlined, but the test and the other way stay in the loop. */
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

template <class AnyFilter>
static void loop(const AnyFilter &filter, unsigned *a, int n)
{
    for (int i = 0; i < n; i++)
        a[i] = filter.apply(a[i]);
}

extern "C" void run(const Filter *filter, unsigned *a, int n)
{
    if (auto *gain = dynamic_cast<const Gain *>(filter)) {
        Gain copy(gain->factor);
        loop(copy, a, n);
    } else {
        loop(*filter, a, n);
    }
}

extern "C" Filter *new_gain(unsigned factor) { return new Gain(factor); }
extern "C" Filter *new_mask(unsigned bits) { return new Mask(bits); }
extern "C" void drop(Filter *filter) { delete filter; }
