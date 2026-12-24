/* Most shapes are rectangles, and only a profile can tell the compiler. */
#include <cstdio>

// ANCHOR: total
struct Shape {
    virtual int area() const = 0;
    virtual ~Shape() = default;
};

Shape *make(int i);  // in shapes.cc

__attribute__((noinline, noclone))
long total(Shape *const *shapes, int n)
{
    long sum = 0;
    for (int i = 0; i < n; i++)
        sum += shapes[i]->area();
    return sum;
}
// ANCHOR_END: total

int main()
{
    enum { N = 1000 };
    static Shape *shapes[N];
    for (int i = 0; i < N; i++)
        shapes[i] = make(i);
    long sum = 0;
    for (int round = 0; round < 1000; round++)
        sum += total(shapes, N);
    std::printf("%ld\n", sum);
    for (int i = 0; i < N; i++)
        delete shapes[i];
}
