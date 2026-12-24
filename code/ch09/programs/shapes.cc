struct Shape {
    virtual int area() const = 0;
    virtual ~Shape() = default;
};

struct Rect final : Shape {
    int w, h;
    Rect(int w, int h) : w(w), h(h) {}
    int area() const override { return w * h; }
};

struct Square final : Shape {
    int side;
    explicit Square(int side) : side(side) {}
    int area() const override { return side * side; }
};

Shape *make(int i)
{
    if (i % 100 == 99)
        return new Square(i);
    return new Rect(i, 2);
}
