/* A virtual call from a constructor. */
#include <cstdio>

// ANCHOR: constructor
struct Base {
    Base() { announce(); }
    virtual void announce() { std::puts("Base"); }
    virtual ~Base() = default;
};

struct Derived : Base {
    void announce() override { std::puts("Derived"); }
};

int main()
{
    Derived d;
    static_cast<Base &>(d).announce();
}
// ANCHOR_END: constructor
