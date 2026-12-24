#include <algorithm>
#include <functional>

// ANCHOR: transform
extern "C"
void add_transform(float *c, const float *a, const float *b, int n)
{
    std::transform(a, a + n, b, c, std::plus<>{});
}
// ANCHOR_END: transform
