// ANCHOR: classes
struct Shape {
    virtual int area() const = 0;
    virtual int edges() const = 0;
    virtual ~Shape() = default;
};

struct Rect : Shape {
    int w, h;
    Rect(int w, int h) : w(w), h(h) {}
    int area() const override { return w * h; }
    int edges() const override { return 4; }
};

struct Square final : Rect {
    explicit Square(int side) : Rect(side, side) {}
};
// ANCHOR_END: classes

// ANCHOR: forms
extern "C" int through_base(const Shape &s) { return s.area(); }

extern "C" int through_open(const Rect &r) { return r.area(); }

extern "C" int through_final(const Square &s) { return s.area(); }

extern "C" int through_name(const Rect &r) { return r.Rect::area(); }

extern "C" int through_object(int w, int h)
{
    Rect r(w, h);
    const Shape &s = r;
    return s.area();
}
// ANCHOR_END: forms

extern "C" Shape *new_rect(int w, int h) { return new Rect(w, h); }
extern "C" Shape *new_square(int side) { return new Square(side); }
extern "C" void drop(Shape *s) { delete s; }
