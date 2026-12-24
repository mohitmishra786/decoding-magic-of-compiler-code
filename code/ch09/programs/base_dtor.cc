/* A base class without a virtual destructor. */
#include <cstdio>

// ANCHOR: leak
struct Reader {
    virtual int next() = 0;
};

struct Buffered : Reader {
    int *data = new int[1000]();
    int next() override { return data[0]; }
    ~Buffered() { delete[] data; }
};

int main()
{
    Reader *r = new Buffered;
    std::printf("%d\n", r->next());
    delete r;  // runs ~Reader, not ~Buffered
}
// ANCHOR_END: leak
