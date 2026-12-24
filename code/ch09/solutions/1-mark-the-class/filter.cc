/* With `final`, a reference to Gain can only refer to a Gain. The compiler knows
 * the target of the call and inlines it.
 *
 * Common wrong answer: `inline` on apply(). A function defined inside its class
 * is inline already, and the word does not say which function gets called. */
struct Filter {
    virtual unsigned apply(unsigned x) const = 0;
    virtual ~Filter() = default;
};

struct Gain final : Filter {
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
