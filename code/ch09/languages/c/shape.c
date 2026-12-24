// ANCHOR: shape
struct shape;

struct shape_calls {
    int (*area)(const struct shape *);
    int (*edges)(const struct shape *);
};

struct shape {
    const struct shape_calls *calls;
    int w, h;
};

int shape_area(const struct shape *s)
{
    return s->calls->area(s);
}
// ANCHOR_END: shape

static int rect_area(const struct shape *s) { return s->w * s->h; }
static int rect_edges(const struct shape *s) { (void)s; return 4; }

const struct shape_calls rect_calls = {rect_area, rect_edges};
