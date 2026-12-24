// ANCHOR: shape
struct Shape {
    virtual int area() const;
    virtual int edges() const;
    virtual ~Shape();
    int id;
};
// ANCHOR_END: shape

int Shape::area() const { return 0; }
int Shape::edges() const { return 0; }
Shape::~Shape() = default;

// ANCHOR: calls
extern "C" int call_area(const Shape &s) { return s.area() + 1; }

extern "C" int call_edges(const Shape &s) { return s.edges() + 1; }
// ANCHOR_END: calls

extern "C" int table_slots()
{
    Shape s;
    return call_area(s) + call_edges(s) + (int)sizeof s;
}
