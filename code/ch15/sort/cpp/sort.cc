#include <algorithm>
#include <cstddef>

// ANCHOR: sort
extern "C" void sort_pointer(int *a, size_t n, bool (*less)(int, int))
{
    std::sort(a, a + n, less);
}

extern "C" void sort_lambda(int *a, size_t n)
{
    std::sort(a, a + n, [](int x, int y) { return x < y; });
}
// ANCHOR_END: sort
