// ANCHOR: types
#include <variant>

struct Rect { int w, h; int area() const { return w * h; } };
struct Square { int side; int area() const { return side * side; } };
struct Strip { int length; int area() const { return length; } };

using Shape = std::variant<Rect, Square, Strip>;
// ANCHOR_END: types

// ANCHOR: visit
extern "C" int area_variant(const Shape &s)
{
    return std::visit([](const auto &x) { return x.area(); }, s);
}
// ANCHOR_END: visit

// ANCHOR: template
template <class T>
int total_area(const T *shapes, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += shapes[i].area();
    return sum;
}
// ANCHOR_END: template

extern "C" int total_rects(const Rect *a, int n) { return total_area(a, n); }
extern "C" int total_squares(const Square *a, int n) { return total_area(a, n); }

extern "C" int area_of_kind(int kind, int x, int y)
{
    if (kind == 0)
        return area_variant(Rect{x, y});
    if (kind == 1)
        return area_variant(Square{x});
    return area_variant(Strip{x});
}
