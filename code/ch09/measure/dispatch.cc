/* One total over shapes of three kinds: virtual calls, a variant, and one array
 * for each kind. The kinds come in blocks or in random order. The order is the
 * same in every run, so a processor may learn a short one. The long one has a
 * million shapes. */
#include "../../common/bench.h"
#include <memory>
#include <variant>
#include <vector>

struct Shape {
    virtual int area() const = 0;
    virtual ~Shape() = default;
};
struct Rect final : Shape { int w, h; Rect(int w, int h) : w(w), h(h) {} int area() const override { return w * h; } };
struct Square final : Shape { int side; explicit Square(int s) : side(s) {} int area() const override { return side * side; } };
struct Strip final : Shape { int length; explicit Strip(int l) : length(l) {} int area() const override { return length + 7; } };

struct R { int w, h; int area() const { return w * h; } };
struct S { int side; int area() const { return side * side; } };
struct T { int length; int area() const { return length + 7; } };
using Any = std::variant<R, S, T>;

static int N, ROUNDS;
static std::vector<Shape *> pointers;
static std::vector<Any> variants;
static std::vector<R> rects;
static std::vector<S> squares;
static std::vector<T> strips;
static volatile int sink;

static void by_virtual(void *)
{
    int sum = 0;
    for (int r = 0; r < ROUNDS; r++)
        for (Shape *s : pointers)
            sum += s->area();
    sink = sum;
}
static void by_variant(void *)
{
    int sum = 0;
    for (int r = 0; r < ROUNDS; r++)
        for (const Any &a : variants)
            sum += std::visit([](const auto &s) { return s.area(); }, a);
    sink = sum;
}
static void by_kind(void *)
{
    int sum = 0;
    for (int r = 0; r < ROUNDS; r++) {
        for (const R &s : rects) sum += s.area();
        for (const S &s : squares) sum += s.area();
        for (const T &s : strips) sum += s.area();
        __asm__ volatile("" : : : "memory");
    }
    sink = sum;
}

static uint32_t next_random()
{
    static uint64_t state = 88172645463325252u;
    state ^= state << 13, state ^= state >> 7, state ^= state << 17;
    return (uint32_t)(state >> 20);
}

static void fill(bool shuffle)
{
    // One pool per kind, so that both orders read the same memory.
    static std::vector<Rect> r;
    static std::vector<Square> s;
    static std::vector<Strip> t;
    std::vector<int> kinds((size_t)N);
    for (int i = 0; i < N; i++)
        kinds[(size_t)i] = (int)((long)i * 3 / N);
    if (shuffle)
        for (int i = N - 1; i > 0; i--)
            std::swap(kinds[(size_t)i], kinds[next_random() % (unsigned)(i + 1)]);
    size_t n = (size_t)N;
    r.clear(), s.clear(), t.clear(), r.reserve(n), s.reserve(n), t.reserve(n);
    pointers.clear(), variants.clear(), rects.clear(), squares.clear(), strips.clear();
    for (int i = 0; i < N; i++) {
        int x = i % 50, y = i % 7;
        if (kinds[(size_t)i] == 0) {
            r.emplace_back(x, y), pointers.push_back(&r.back());
            variants.push_back(R{x, y}), rects.push_back(R{x, y});
        } else if (kinds[(size_t)i] == 1) {
            s.emplace_back(x), pointers.push_back(&s.back());
            variants.push_back(S{x}), squares.push_back(S{x});
        } else {
            t.emplace_back(x), pointers.push_back(&t.back());
            variants.push_back(T{x}), strips.push_back(T{x});
        }
    }
}

int main()
{
    bench_header();
    for (N = 10000, ROUNDS = 20; N <= 1000000; N *= 100, ROUNDS = 1) {
        double count = (double)N * ROUNDS;
        const char *size = N == 10000 ? "10,000" : "1,000,000";
        char name[40];
        for (int shuffle = 0; shuffle < 2; shuffle++) {
            const char *order = shuffle ? "random" : "blocks";
            fill(shuffle);
            snprintf(name, sizeof name, "%s %s, virtual", size, order), bench(name, by_virtual, 0, count);
            snprintf(name, sizeof name, "%s %s, variant", size, order), bench(name, by_variant, 0, count);
        }
        snprintf(name, sizeof name, "%s, array per kind", size), bench(name, by_kind, 0, count);
    }
}
